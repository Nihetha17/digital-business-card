const mongoose = require("mongoose");

const businessCardSchema = new mongoose.Schema({
  userId: {
    type: mongoose.Schema.Types.ObjectId,
    ref: "User",
    required: true,
  },

  designation: String,

  company: String,

  phone: String,

  website: String,

  linkedin: String,

  portfolio: String,

  bio: String,

qrCode: String,

views: {
  type: Number,
  default: 0,
},

contactsSaved: {
  type: Number,
  default: 0,
},

shares: {
  type: Number,
  default: 0,
},
});

module.exports = mongoose.model(
  "BusinessCard",
  businessCardSchema
);