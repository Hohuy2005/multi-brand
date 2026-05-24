const BASE_URL = "http://localhost:8000";

export const API = {
  LOGIN: `${BASE_URL}/auth-SuperAdmin/api/login`,
  GET_DASHBOARD: (storeId) =>
    `${BASE_URL}/auth-SuperAdmin/api/dashboard/${storeId}`,
  GET_OWNER: `${BASE_URL}/owner-SuperAdmin/api/AllOwner`,
  UPDATE_OWNER_STATUS: (id_own) =>
    `${BASE_URL}/owner-SuperAdmin/api/UpdateOwnerStatus/${id_own}`,
  GET_ALL_PACKAGES: `${BASE_URL}/package-SuperAdmin/api/packages`,
  GET_PACKAGE_BY_ID: (id) =>
    `${BASE_URL}/package-SuperAdmin/api/getPackageById/${id}`,
  CREATE_PACKAGE: `${BASE_URL}/package-SuperAdmin/api/packages`,
  UPDATE_PACKAGE: (id) => `${BASE_URL}/package-SuperAdmin/api/packages/${id}`,
  DELETE_PACKAGE: (id) => `${BASE_URL}/package-SuperAdmin/api/packages/${id}`,
  TOGGLE_PACKAGE_ACTIVE: (id) =>
    `${BASE_URL}/package-SuperAdmin/api/packages/${id}/active`,
  TOGGLE_PACKAGE_HIGHLIGHT: (id) =>
    `${BASE_URL}/package-SuperAdmin/api/packages/${id}/highlight`,
  GET_CONTRACT: `${BASE_URL}/contract-SuperAdmin/api/contract`,
  VERIFY_CONTRACT: (id) => `${BASE_URL}/contract-SuperAdmin/api/verify/${id}`,
  AI_SUMMARY: `${BASE_URL}/AiModule/dashboard/summary`,
  AI_CUSTOMERS: `${BASE_URL}/AiModule/dashboard/customers`,
  AI_FORECAST: `${BASE_URL}/AiModule/dashboard/forecast`,
};

export const IMG_PRODUCT = (imgName) =>
  `${BASE_URL}/product-SuperAdmin/img/${imgName}`;

export const IMG_AVATAR = (imgName) =>
  `${BASE_URL}/employee-SuperAdmin/img/${imgName}`;
