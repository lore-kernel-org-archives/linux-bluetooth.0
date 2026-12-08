Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728925;
	b=K/CNJqM7sOlNOEyMR74GaY3bJSD3J7sau3mdkJUWOY4XkvFLB/0eoBLK2N/yHbmQ4/a/
	 s8E9OIpK9pkBHRRsvTvCEH3eZs+9ksFUq0cW2zAD7iNMQthU2CKAZ3irwjP82j8hl9o7x
	 MPtKLZFjrbkCgEAQKNwqwYRqRXyZjzJUoh8Q31XnCRTBug/hBqdN2gJj+T1hlBrBNiyZb
	 nd1RCvcbd+xzZulC4NmXuACPdqTicpzYb0FGQTkiL8jNHjJ+4iuCltdRxBVN0IX8ltKqh
	 5FCDgE3yBpuloC+DjabaBSzGFHJzmVC3WQXwus/d8IpC7C8n1C3mSAZ6txJGmCjJDiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
	b=EBItF7f4fAtT8kdVf+mh5/infujgcYVB6DThHQZYnR1Vycfh+Lby0sZHVRgfOMqoDzCw
	 bjjPN9JyNI5/CutTGzBkKqsxzkyCgO7BQEdyoEurmNlPgSpBbsS+sdyuZeOpNLEs/+lxm
	 Z7xwMum+jjWanu6ounYtQxhgT0FXSoK9D37H2osEwSk0JwK8F4IMkM1L4ijmDh8LYF34Y
	 pYs7KlzYI+tgfqyxDCc0NimrytuxoJ+wvn+vw5OgmKdyX9Qw7R8ucmH3VOLh8ama+hA4K
	 qH95KnPYEydzwN+frSbcn23+kaKfsX/NG9ic+iYnYx+2BqZVqrcr4yiqyP7gjaXpFJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJuAh4Wq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y23t1hpe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B307606A330
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 11:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B307606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJuAh4Wq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y23t1hpe
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886rWP1745627
	for <linux-bluetooth@vger.kernel.org>; Tue, 8 Dec 2026 11:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=; b=DJuAh4WqRFeFj19W
	uaB2VG4SlSUOnuKHHr+MzNUYtL+TQCLAixYQACnkJO7hl80JHsRS6Qc0oEGUTW/4
	Y/00BiZRMnSoeMSM5ROjia05DUhrHWQfuGjYrdpc5ROiO9X2J35yQnRpOv72jmco
	KrX39EdiKw5PK5/5zouwKdZjtcBtnidN3yOkRCUI1vNWJk2g7InAcVTCutHMF6zb
	1eCSBkAoIEnSB9yVI0U7eiorenqpYAJ8w0otUteFO32gJSCIrLKbEciwJwxPIc4f
	qUFOB6PJTXa2zrnmSGrLT0qGmE7lE4wbBz0Agbgu4fd5U0+IvtXsbTag6+4ZdPQP
	jzNbDA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3ernkv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 11:22:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so832025785a.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 03:22:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728923; cv=none;
        d=google.com; s=arc-20260327;
        b=Z3w+axs3iNWh43kXXXUz83XRUuEaG2IVODLW7r8KFHO1Op8SXVt1Z/rHPleKh8RhP+
         C+xo1SC8BbBGSCzEoOWyTvWMf1ORcnuFhTVLVEEbTNTXGEivXLeCmAVEN738owD8Z/kn
         f0LDYL9OeT5wEKZZwiGJkDxmEWbFhtf7r54yARerTx56gHQaNqU/uOvyfKu3ohJ+g9Qq
         9nQPwQb0Px+xD1cvXu5UfpFqL4N7TRBwkoeikQMsh41yzTXAfq9C5Dq4pmScwTj+iG65
         wAyaIRHWhhMLeYozJFgGP+6/AAqnfqKy5KyIumuSybVo74u319Ghfg/8xg/X+bFD8B0+
         jFHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        fh=/eAS9F0poEJCUG+wlf12uhkq5mWJyJb/rwlV7wj+cX0=;
        b=C65SG+rqjVp7Z+TCURVaowNB8imuYWPiTb6vd81QMHCVtKK7K+zquIhuNB57B1zcX5
         rpVEB0+Dfo1illzB5RT++RDaAn/6Kd8KLzjfHuag3RMZTVS7+WfgDm7R8g3EwgnQ9qkO
         vT8rW5FnKiSCssqiSfTqmX3RM+58KvLX+71MlMpYeCWBzg9mW8o20RPcsE9hyqr0iuY/
         NBUATzCqokRYA45fo0D9gy7FHjC+tRZvMMOMXh81cZj2Pn9R3MVXCYlVz5Nx+d9hn1YG
         Oj68ZSXRwFivJwL7u5tB4+j2cBeXh6g5nhrFPIQc8I2XWqh9HmbFhLQYliKw6XDnq/zu
         q0LQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728923; x=1797333723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        b=Y23t1hperoU8skDuJovDuDxAwYqjZ2y2xF92+ZSng8IYdIlGr7ajstTLSjHWSCwqM+
         XWp8LHZ1xn4hoRr+ehC9dfyRAQeN9EFtZN1qYgseTC/T8She8O4/VXfdyqcX0mqDehwo
         uYPCCewlhJOnfiBWBoEQCOgoAdSj/9B08TxuiayB9gu6b1+AC2K71eD1JhWRTtjbPE2O
         QgjRtoJVgfE7GOy2gxBIKf5K/OiX6tKeozJd2lq3UlN6WW/3INoaqWqcv2woExjcs3Sp
         E0Q+zWy3YSdrPhbdx1NFG8L6J1edwDkERP0TxhOzt6zVmWAY8PzshdsWBNpafii89VNz
         /+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728923; x=1797333723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        b=S0LBuiRc7Wzs2XvsJYeW9dkLbRUNE2lnbeqoCp4jC4PbTmIGhAL9CZ6ZSLK2Lxl/4Z
         bjexnUDx9aY8fMYCFGzaVFvhy15i0yDH6mt/WPOE9fxy8UevZhuSRwrw6dHhOJLUBBeN
         rYBI9O6HO7saPIIZncgAMK1X+w/HyYZ6uc94PG0eorejfwGWz/NxSv2ExPJ0zKTfZlQp
         FcmanMStehyXaCI8jRSoTGA60hgxfz90cqOw/NznbUFX617gP1iYWRyWUT+HSlkgD0AZ
         saGYH1HYOsjgcu1wJNuQSb5klGHg0++IlAivgx5mldVohHi88gTyHSPCKKD4buvb+/6p
         ZMNQ==
X-Forwarded-Encrypted: i=1; AL+hErGKvSMSwH3fGTSBMjPVFXNOTmyW0WogZ5xgGw7VdctxL5RfGQUwTWvVZwN4qN50OepiKpPA0bpn7d4K61heu3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9szFITmEk7Pzn2+M7mXRtjYmdpJShzljF83UilzhJVfQOGRVSW
	1Sa+AcS0YDw9yUB/Hc/nPHs8WitikEtNY8VShkc65A8O1pzFOoCrj0GeSyywVlpu8oz4JLzc2g4
	Nnd7OAzpccEIvLdjN3icDXZbo5Gkh9B84E/M5mwLrivfQmALRhvAFhF0+ZNoUjUk+Gl3lSWK3Xm
	hQmPvI1rrmcNnyJmSvl4506OKc86L3qB9FDxOEW+4hx2RjRw==
X-Gm-Gg: AZFdTZe+6OtJtnAjleXQzRtc/X1tJW1xhKVbuvhc0+OybXaRUG6MzEPRIehk3RC3feX
	Ts/Nbqnc1cZEFFYe2vhqDFYChHlW9zqYnZ4JaNpy0WYbLyh0rAFN4YWTNob0N9Pdq3c8vdd4MvB
	Bx1fiWciqlDDdB+JRKdsJtggKHpgOa6ZJ3MWo/sNwCDvhGD88VPWp8evphbeTkmFnvPqEjr6UGV
	tNnZKajJhfQVrJb3u8vPnB/nH6MHxfzNjekR39FXdVM9lV7KDLPB9feqsBMOjr1b7aoz6KTu2c=
X-Received: by 2002:a05:620a:4143:b0:939:6dea:374d with SMTP id af79cd13be357-94a82e07acdmr2207667185a.49.1796728923355;
        Tue, 08 Dec 2026 03:22:03 -0800 (PST)
X-Received: by 2002:a05:620a:4143:b0:939:6dea:374d with SMTP id
 af79cd13be357-94a82e07acdmr2207662385a.49.1796728922828; Tue, 08 Dec 2026
 03:22:02 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205015945.1695359-1-xiaqinghuan@mail.ustc.edu.cn> <20261205015945.1695359-3-xiaqinghuan@mail.ustc.edu.cn>
In-Reply-To: <20261205015945.1695359-3-xiaqinghuan@mail.ustc.edu.cn>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:21:51 +0100
X-Gm-Features: Aa3M54rvxPU0V2Eciw39cYh59R3CE5shzPDbPKrieUdx4XFORRWR3lXEtpi__8U
Message-ID: <CAFEp6-20w7jL2tsL26Z9712vHJoWeCMZMB44PZBbJ2Zu_=pTyQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] Bluetooth: hci_qca: add WCN7861
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        linux-bluetooth@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: SOJa4bChPcJsZsFsNL-RgE-O92WjAJzD
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17e85c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=GikSApBjVG7r1zl_aAEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX95zYWR/1Atky
 mz00wm7yLEFPBmSa13L0n9sJwbiUJCFRSbcifOADNik+pmtw1FuFOlNTSBx6L3KY/9pPBFYCUTg
 QU772YJTFroFjj4SdRFRxQ4zTCdAwIk=
X-Proofpoint-ORIG-GUID: SOJa4bChPcJsZsFsNL-RgE-O92WjAJzD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX7WVcGJzlrCdY
 TEhAUIPqRSuePjtQKApZ9tSsvQCT85cR6jWbbTn+5J98U3nVdYjA/ThlPzjpkLNEHMCfMMyb+Ci
 5q9O1P+vdy7ERR/UpxhxJaUE4FUHr+Twt6+t/Wx9CsRLYgR+K1lXccE7gWYI6TwrmXISi3Cqq7v
 6gbpEtKbiu/AWMgFCeo0Nbs1473rxIVGXgVRp/r79mAdMD3nb3azHxBv9BhX2DLNu2QGVFxqEK+
 P/rIS39HDjAgcrxVvWc98b6CdW82V0v9Mw4MbjF1Lxdb7QHFXudA56KgqMgwYWWQMTXPK/AZ2Yu
 qIF+YtohEsogFRb47r5+6CwP+MK8IK2y2VWAlc2i5yfSp1M/JlHxtkbzTFzYSpskHqt8AuUJq2U
 7OxzygvyxdSuhnpDEQgReWCkGxCS+QRwfjFNGZsQvUZniYiwj2Vauc8JUftaC94LqQy6i5oM5c6
 0iPhM6WSpc1eYaDKz+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038

Hi Qianhu,

On Sat, Dec 5, 2026 at 2:59=E2=80=AFAM Qianhui Xu <xiaqinghuan@mail.ustc.ed=
u.cn> wrote:
>
> WCN7861 is a UART-attached controller that uses the same setup and
> firmware download sequence as the WCN7850.  It ships its own firmware
> images and PMU rails, so boards describe it with a dedicated compatible;
> without a match entry the serdev driver never probes and the controller
> stays unconfigured.
>
> Reuse qca_soc_data_wcn7850 for it.  The firmware files are taken from the
> firmware-name property in the device tree, which boards already provide,
> so no new soc_type is required here.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  drivers/bluetooth/hci_qca.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index 158f294c18902..2482d9026bc4e 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@ -2830,6 +2830,7 @@ static const struct of_device_id qca_bluetooth_of_m=
atch[] =3D {
>         { .compatible =3D "qcom,wcn6750-bt", .data =3D &qca_soc_data_wcn6=
750},
>         { .compatible =3D "qcom,wcn6855-bt", .data =3D &qca_soc_data_wcn6=
855},
>         { .compatible =3D "qcom,wcn7850-bt", .data =3D &qca_soc_data_wcn7=
850},
> +       { .compatible =3D "qcom,wcn7861-bt", .data =3D &qca_soc_data_wcn7=
850},

Is there a reason not to use "qcom,wcn7850-bt" as fallback compatible?

>         { /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(of, qca_bluetooth_of_match);
> --
> 2.53.0
>
>
