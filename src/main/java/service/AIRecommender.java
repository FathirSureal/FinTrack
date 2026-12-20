package service;

import java.util.List;
import java.util.Map;
import model.BudgetRecommendation;
import model.Category;

public interface AIRecommender {
    List<BudgetRecommendation> generateRecommendation(
            double monthlyIncome,
            Map<Category, Double> expenseHistory,
            List<Category> categories);
}