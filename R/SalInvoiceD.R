#' 发票上传生成生成器界面
#'
#' @param colTitles  主页标题
#' @param widthRates 左右比例
#' @param func_left 左函数
#' @param func_right 右函数
#' @param tabTitle 标题
#' @param func_bottom  下面一栏
#'
#' @return 返回值
#' @import tsui
#' @export
#'
#' @examples
#' SalInvoiceDUI()
SalInvoiceDUI <- function(tabTitle ='发票上传D',
                          colTitles =c('操作区域','操作区域','显示区域'),
                          widthRates =c(6,6,12),
                          func_left = SalInvoiceDUI_left,
                          func_right =SalInvoiceDUI_right,
                          func_bottom = SalInvoiceDUI_bottom
) {

  #三栏式设置，可以复制
  res = tsui::uiGen3(tabTitle = tabTitle,colTitles =colTitles,widthRates = widthRates,func_left = func_left,func_right = func_right,func_bottom = func_bottom )
  return(res)

}





#' 请输入文件
#'
#' @return 返回值
#' @export
#'
#' @examples
#' SalInvoiceDUI_left()
SalInvoiceDUI_left <- function() {


  res <- tagList(

    tsui::uiTemplate(templateName = '发票上传模板D'),

    tsui::mdl_files(id = 'multi_files_SalInvoiceD',label = '多文件显示',fileType = '.xlsx'),

    shiny::actionButton('btn_SalInvoiceD_click','上传文件')



  )
  return(res)

}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' SalInvoiceDUI_bottom()
SalInvoiceDUI_right <- function() {
  res <- tagList(


    tsui::layout_2C(x =tsui::mdl_text2(id = 'text_SalInvoiceD_Invoice',label = '发票号',value = '') ,
                    y = tsui::mdl_dateRange(id = 'date_SalInvoiceD_Date',label = '日期范围')),

    shiny::actionButton('btn_SalInvoiceD_view','查询')








  )
  return(res)

}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' SalInvoiceDUI_bottom()
SalInvoiceDUI_bottom <- function() {
  res <- tagList(
    tsui::uiScrollX(tsui::mdl_dataTable(id = 'SalInvoiceD_resultView',label ='结果显示' ))

  )
  return(res)

}
