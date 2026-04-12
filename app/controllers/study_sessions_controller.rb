class StudySessionsController < ApplicationController
  # GET /study_sessions
  def index
    @sessions = StudySession.all
    render json: @sessions
  end

  # POST /study_sessions
  def create
    @session = StudySession.new(session_params)

    if @session.save
      render json: @session, status: :created
    else
      render json: @session.errors, status: :unprocessable_entity
    end
  end

  private

  # Para evitar que enviem campos maliciosos:
  def session_params
    params.require(:study_session).permit(:subject, :minutes, :date)
  end
end