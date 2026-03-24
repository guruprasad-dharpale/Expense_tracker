class ExpensesController < ApplicationController
  skip_before_action :verify_authenticity_token
  before_action :authenticate_user!
  def index
    @expenses = current_user.expenses
    @total = @expenses.sum(:amount)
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
    redirect_to expenses_path , alert: "Expense deleted successfully"
  end
  def create
    @expense =Expense.new(expense_params)
    @expense.user=current_user
    if @expense.save
    redirect_to expenses_path , notice: "Expense created successfully"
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
    redirect_to expenses_path , notice: "Expense updated successfully"
    else
      puts "entered else block"
      render :edit, status: :unprocessable_entity
    end
  end

  private 

  def expense_params
        # params.expect(:Expense [:title, :amount, :categary ,:date ])
        params.require(:expense).permit!

  end 
end
