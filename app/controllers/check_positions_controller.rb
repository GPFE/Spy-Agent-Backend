class CheckPositionsController < ApplicationController
    def check
        real_position = Character.find(params[:spyId]).location
        guesed_position = { x: params[:position][:x], y: params[:position][:y] }
        p "8888888888888"
        p real_position
        p guesed_position
        render json: { correct:  _positions_match(guesed_position, real_position) }
    end

    def check_params
        params.require(:position).permit("x", "y")
        params.require(:spyId)
    end

    private

    def _positions_match(guesed_position, position)
        positionXDifference = (guesed_position[:x] - position[:x]).abs()
        positionYDifference = (guesed_position[:y] - position[:y]).abs()

        if (positionXDifference < 80 && positionYDifference < 100)
            return true
        end

        false
    end
end
