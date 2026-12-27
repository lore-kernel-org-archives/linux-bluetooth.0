Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397679;
	b=etlGDseCR4qorHWLV/25Ug5nOTkveZNADgYwc/HvjGWfo/cplPG5WAk7onsGNYJP5jwF
	 AAlJJqBrG1BCwW5E/iSJhYmz1otOzdXFh6RzgVYEr2RayLnX0bflAY5FUW7ZhVoaM1gKI
	 bvRSce8q+0XmHpF6SvJlMHiEaQjlAZzqQfTMEqXX6W1brg5iE17cNedamRkPi9EGiXQ0s
	 WqJWnBiKHEcxeJtoR7PfXtaE4HOs39lIuJ4A0ovpc38QpPQWf713H3R/6jcVJKHvFa7+y
	 T0H0cO8iibehXsp5sgLu/qbFg0sbD6f9rSgnpo3UpWViocMW67Vyh+3RtF7iRRskfpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397679;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
	b=KxJDRL9wpdxfDmDW4Goo35NYP/NaAuJ7JMlvLgjstUnwpqY3kV0k0IUSsRRM8UvyO3ey
	 Tym101PmLSEDZXGjlzMtvw9YEpcd1pV3XwbS2iMAjSrXZiLSfS/qAPhLeoZrlDMCUbWw4
	 +1yOqBLaDefspmz1+zU2E71HNcv6+rh+fpJWMxwK6HiEQHM95TYGJ9iBTEud8pkidh1jf
	 SDdyD2JeWgmbc0GArHb+QDIHXhvHcGl96uvTa7Rh+gulD9/RIDDd2wbe3ZAyELEc/TJ7x
	 xNyOJhyXf2WUz+EPrtErhsPaEZ1ii5wfLSRUyUVBBBkpdkjl4g6IlEVnjvhfj15xPLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ahjaAq9B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="h/DyiBFy";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14604606A68A
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14604606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ahjaAq9B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h/DyiBFy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBlfXG3186902
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=; b=ahjaAq9Bx7NYpESB
	utOQ9BMIOOp2AQSlpQ6YlPoMXj/endcmwl/zJG66Dv2naPkESQ9/5h7nm2F+sLQg
	W0fgtetqiMk6p39BRHSu9zhzZa0LbgEPkUv4BCFtyhomP9MyRA0kYIQa6vRyKvJ/
	ojIzPJLEHjtBbGvRh36bBOlS64pkj2h5JC3Bl6qVj+oh6CZCAI9+YRUwo/QVfvsJ
	Dj608/xTj57vdZz3+0vo4Lia8poQjbTzP8N4oBaeM6UtNLCbM2Nq3xpJttLLHUjR
	hjQTDQZ/vUeqTEup1DeM2Iv26l1I7z1Mz3AsSGKFJUF792v38eakmximqwX6hVsJ
	skUAOg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9tuwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:54:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37beso1118138185a.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397676; x=1799002476; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
        b=h/DyiBFyGYOluZQ04iVicQCVNOGSKj97Bnso+NeMR+PbrlsGJO6pbOHN5Zdkd9m66Q
         8EKwVs9ksmigV707QMySYaVEAVWeB7qEKxSLSCHB2ilJt02L04H+MvCwLBg6A+g5urMn
         x2nOpPpIpHJwMhPFDor5h0qRMuTJeRVErlCu3YkDBDplv+1W7GsL0geTm+tPHqWHha63
         tMz1uqJ/UwXVzWdOETraBcdfiu5pHCcnfVRe8IVmAeeEPBRAjDSh29LrAycczinv/CTg
         NKDrVXP943u2wunnTwmoSvnhQ5nD0uzJ3ydxotkRas4JHzYFrWGv3g2axGSOf5WTIUAp
         jLSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397676; x=1799002476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
        b=FNYLx2iRayEZwKo+DekxC4ixbySq056dqzozQxdrD+AuRk5u5MvzgGyeVQwcaarxhO
         VkK5Q/0ojKfvJWWjL3cTLmIN4QqHJZMEmspa6gw/JUPnvMfRRj/eJY9yTa9aQDkRMdg7
         a0WqJxs+alintIsusF5UsqYrvmBPuIZ1S3XnCBXAMa1D7CYsMnwX8iCHt3tidXs5A2Ji
         jZtZDtuVPrIrbGpAFPLfwgS4/SbGlUGaRCzODZ1jgGK7YoOTswGauF1V30XypyMd5hbR
         xnph7gp14L0DrrMxTtMc+dL5XrevaSpFXZOlVnXZnPrLt7vY/xj8BRXGkYxrQdzyFVvP
         Tgew==
X-Forwarded-Encrypted: i=1; AL+hErH9O3UDMmD1iW8ZDJ4OQo4UirWRt+2CirK7wV5bbvTDsFka1IQqN1Q/H5p53/uWZ60DD2uKNTpKh8/AfK16zic=@vger.kernel.org
X-Gm-Message-State: AB4q+uEARVPcR7kMcCIpbvWOOmT2ANmXOaJKkjFTKEpmIjppXnboWh0X
	SbnxwDDqQDs6QREfAqdfL2yhUeolCwL6jgIbioHRDt9UPK3nqTNxDq0uh1DMlWud0UbBisjrg4W
	z/l8qduHXEKgaEJ/x61ZNFe1kGUFcqu84e1Rs7+sHaFKz5oNU9Vuxv9XoTFm7pMKj+dO3Qhc=
X-Gm-Gg: AZFdTZdD7UkpHgQX7g9wJ/p6dI+b/WbFcTJcEWYaUYDcTiNkvPR2sBUTjQ9LziYAE2i
	2xZ1oOQiocDzo+txJBE/r11gdygfwiLtIXGS+R/NRKJ602OlVaHaGBTIczX0kkg9cTVgcncapsp
	DjYHsoD20zQilJ/3wZ2ZUqhPvPcSAqwHQpmZuucupKjU6ChwPw+yvQ7CdRq6EyG7uHl+IQuFA7t
	NYNmSJA9SUEaHKC49BCOKlv3qlx/8YoNRqtqbdN+LkvA0qDD2OdRUzxV9rdQkaOMZ0lfdixPjET
	+jVwuptetvHvBUfAwQmdfAhTMzNzLEQ4uau9o2AXK2SZHete0nf6P9ymGiCxTMwCA7b41YunUQ3
	5SCqMynMU9PGG/gczmkn3ojFGxcyG6QBu2sx4mqMnEqlfRIPs6eoy2XmuKgPh/9M6YgedJNUNHk
	hfhsXu5Nab5m0TWh0vOrdCTniVgU81qPXn29aWmIlAz/saKQoy6SYPzKM1CKq4W9pIdDxjUKqr
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3242188685a.45.1798397676522;
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3242186485a.45.1798397676078;
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:04 +0200
Subject: [PATCH v3 3/5] dt-bindings: bluetooth: qcom,wcn6855-bt: document
 WCN6851
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sm8350-wifi-v3-3-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1158;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=PUZXTxzHbTabsE4dNNp05cz71cy2QmWQQZJQ2IaC2uE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Ur4+19zN3U8ITDW34EPnkQezj2aj2tRdkP
 O/Y5Q2oEwOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe1AAKCRCLPIo+Aiko
 1aNeB/0QfL83nYdbF9LRSRNEBHPB40ii7eZaP9ONcJ1JfTBrZ/HzoRiR0sAbslIv9o/MhclVSlY
 /ryDlFBf3WWE/4v1H7JmzB+zQBteKNmf4YDlx54jQM5YN/D3mbtCyOko0CrAOjdMCCrEplQIZ7i
 qOMOLMHt/Yi5qIkkwwlyrOrXQuRt7JakJui2yEE7c3+ChrkILjv/1oe38fzb3Y+skI8ogaQMtkz
 339tzI781dmlhmXcuGb1toDljWMbO/3celsVNglt0u1QAjTKGTNmUrL1s/QYttn7EFrkf6pMlEo
 cuDpBw7WSCWpshU0tXDrEUShQkablZgJjxkNxMWTx2RsLWen
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b315eed cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=dvh2RpXz9-UaKh2pYLIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: nyRiwboYnkobjGuDyM702-MW64rSfPrc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX+oTUjXKsIhqF
 RghYakg7fGodbH60DnoAbj3XPi5XMB9NHMNxFUu+JGih9btnyH83mFZA6DnyB5TR1SPC7DtmQK5
 xiZnTPbAyLHaxYmzbfjSjYfU8q9URE0HGImqzBY+Kiaf8ds9wUTP3Erk/0pte6SRDtLRXpPZsUn
 tpJ57Yrw4SzqWO84RUeiPA52YEdLkm8QPqDf9P83tKF0Rvon9kNoE+EG/0EscKjP94UrOmZTtwl
 Cg+QV1CF5NMmbwewN8WM6BV6jQT505R4GiHHe/0X9e6pVQwfjH11qh7vePUZF59m7u+z+VAdMBC
 KuRErqWGsS+O3NY6uxqAmD+BHlWQ6rndZF1/PmdGZOhpzv5oVsaaY6ep/vqV9s+wnyaNnLbsMKw
 qJhaB8tgh0Ofvmul0Fz9DehkCYSkCWa/jV/O7wvGCGUjaMlnbDjKqR/en3Npk6Ql8h1ThCXd8hl
 WfnkKEFKbRHmQ/peqHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX8mdUiLRqogk/
 RXZw89aJf20MKdbM21P68jf8i+0+XKSguJsMfD3A30akn3mlqh0XSW4v2mJJH4+3jbCFY6FVn6E
 WFHTjygq4BT8ArBzUWnaF5Zen5aX2y8=
X-Proofpoint-GUID: nyRiwboYnkobjGuDyM702-MW64rSfPrc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

WCN6851 is an earlier version of WCN6855 WiFi/BT chip, compatible with
it. Add a device-specific compat string with the fallback to WCN6855
one.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml        | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
index 0beda26ae8bb..ec766f40a042 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
@@ -13,8 +13,12 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - qcom,wcn6855-bt
+    oneOf:
+      - items:
+          - const: qcom,wcn6851-bt
+          - const: qcom,wcn6855-bt
+      - enum:
+          - qcom,wcn6855-bt
 
   enable-gpios:
     maxItems: 1

-- 
2.47.3

