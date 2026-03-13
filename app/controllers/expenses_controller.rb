class ExpensesController < ApplicationController
  skip_before_action :verify_authenticity_token
  before_action :authenticate_user!
  def index
    @expenses = Expense.all
    @total=Expense.total_amount
  end

  def new 
    @expense = Expense.new
  end

  def show
    @expense = Expense.find(params[:id])

  end
  def destroy
    @expense = Expense.find(params[:id])
    @expense.destroy
    redirect_to expenses_path
  end
  def create
    @expense =Expense.new(expense_params)
    if @expense.save
    redirect_to expenses_path
    else
      @expense.errors.full_messages #saves error msg automaticallyu 
      render :new, status: :unprocessable_entity
    end 
  end

  def edit
    @expense =Expense.find(params[:id])

  end

  def update
    @expense =Expense.find(params[:id])
    if @expense.update(expense_params)
    redirect_to expenses_path
    else
      puts "entered else block"
      render :edit, status: :unprocessable_entity
    end
  end

  private 

  def expense_params
        # params.expect(:Expense [:title, :amount, :categary ,:date ])
        params.required(:expense).permit!

  end 
end
