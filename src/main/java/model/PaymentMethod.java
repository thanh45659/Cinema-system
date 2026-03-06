/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author ADMIN
 */
public class PaymentMethod {
    private int paymentMethodID;
    private String methodName;
    private String description;

    public PaymentMethod() {
    }

    public PaymentMethod(int paymentMethodID, String methodName, String description) {
        this.paymentMethodID = paymentMethodID;
        this.methodName = methodName;
        this.description = description;
    }

    public int getPaymentMethodID() {
        return paymentMethodID;
    }

    public void setPaymentMethodID(int paymentMethodID) {
        this.paymentMethodID = paymentMethodID;
    }

    public String getMethodName() {
        return methodName;
    }

    public void setMethodName(String methodName) {
        this.methodName = methodName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    @Override
    public String toString() {
        return "PaymentMethod{" + "paymentMethodID=" + paymentMethodID + ", methodName=" + methodName + ", description=" + description + '}';
    }
    
}
