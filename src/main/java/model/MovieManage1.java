/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.Date;

/**
 *
 * @author ADMIN
 */
public class MovieManage1 {
    private int id;
    private String title;
    private String genre;
    private String Description;
    private int duration;
    private Date releasedate;
    private String poster;
    private String status;

    public MovieManage1() {
    }

    public MovieManage1(int id, String title, String genre, String Description, int duration, Date releasedate, String poster, String status) {
        this.id = id;
        this.title = title;
        this.genre = genre;
        this.Description = Description;
        this.duration = duration;
        this.releasedate = releasedate;
        this.poster = poster;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public String getDescription() {
        return Description;
    }

    public void setDescription(String Description) {
        this.Description = Description;
    }

    public int getDuration() {
        return duration;
    }

    public void setDuration(int duration) {
        this.duration = duration;
    }

    public Date getReleasedate() {
        return releasedate;
    }

    public void setReleasedate(Date releasedate) {
        this.releasedate = releasedate;
    }

    public String getPoster() {
        return poster;
    }

    public void setPoster(String poster) {
        this.poster = poster;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "MovieManage{" + "id=" + id + ", title=" + title + ", genre=" + genre + ", Description=" + Description + ", duration=" + duration + ", releasedate=" + releasedate + ", poster=" + poster + ", status=" + status + '}';
    }
    
    
}
