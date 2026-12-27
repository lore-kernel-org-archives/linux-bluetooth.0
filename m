Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397680;
	b=YQuaSGUAvTFMJ9ylJghWWwixcTqFQWuT+As7dfjfR7S8p9ss6idoHmhOjMiltMwSVr3N
	 SXqmYOQdp7qHsTzULpqnqkFMe6y1TYCqwFHtRMyeg18Qb2Zs8J/MlmYYkU3T7ecRaih5q
	 j3dgogU/yGxSwARE/lYG0XxP63fHl+JL6mhpMCXWRPCJOX/aDTOnuv74Ya5bH0RUdCNN0
	 Is4Qg04B5+KGlz5n2VOfOVuMqxVxleLbaBfpCyiTNCCbRIg7txjdcEzN6ZK7Y6fIduPYW
	 ygGkLF4cHtiZuOvaTl1AIgBEQTW5cLu7NfVSqGFMzjijN2kaNyhB0He2mICxgWW3oTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
	b=oOEaQZs+n2HAJP95lk6WXpS8OC+IYR4wGmeszIhj6oxhpwMVqQyUFW6nnxaK2U3oKyRV
	 dMvfeUHIMZqS0wDNLZBbzRPSL1L5ep95IkSH1eGc8I5Xxgm15WX7I+kltPXCMlnb+KHGy
	 G6cXIxEjgZvcqzXa+NNBc1ieCDLcitIeQ6LZhrajYAt1DAgXkALZ3tXkqWS1pT9skmI5X
	 58m4nE3xgTU45w9PzX/m2lqFJPJUGNgyQ2E7SGkTj0fKX0/FokK96nRVX4gLzCOgNsuXy
	 U8oVyDfp9m7JPnMfEkqdGnRaV3CBPsppXzuPGdkywNh8V/pmcmJoaGuohGqKu6MBUgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PVg2tx3G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="h/x0Xt2p";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E07606A325
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E07606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PVg2tx3G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h/x0Xt2p
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BREMIAs392185
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:54:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=; b=PVg2tx3G9a9h7zGA
	wMcDbYEWFTzWfUf/6SfiVYu8vbeSs58MU15GrPbD/XX/c6+N514RSxJrYXYrNNZF
	FsTlJ9NsZAfCJcg9vm4v815bNxPTYdwQTO0aRZXgBIQqYmAWqCfxd1ZODTEjpvF+
	nxZzgCC27B0CJvzTWNxj2RiEYiLA4WHW1RT2vb7mMnPPpCIfU7/yDU2hh6vBorTB
	t26ZhK6E6SBOJtvcfWKNzCSccspRy97S19VW8jqQaYjDWYlwkir+gouzbKZRwHUk
	DtQEuAJw933CUfgTNhnPo/wPSkggrEaQCQf3aacwzXVVGOKUHFwGYEc/bnN6CMA/
	uif2bg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0txg2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:54:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9525571f5ccso278937685a.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397679; x=1799002479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
        b=h/x0Xt2pNR401fyRaAFXdrl//2BcFzzWsG3O4himvHXc0ru7wOIvHGei9nuyB+Lyxf
         Khqrxr2yTljFoWJ56ljdAPaqvMPkSXpMky7SVK3qrvxwugggF+ZUWjCIQOzLVwP46nrF
         p5ch+P2vGaMDPqXl18yAnGLeHgFbrfvMOSbazlMKjsm4vzPviSpcKaWV015/cPQRiiK9
         EJLidF+CUTtLrFLMP71QdY8sgkbIPoF/ejEUhqzAicjYasKNPPBcedAe4eZ/uHV6/qEs
         DEk3z6c0wVQLWqRdKHT5NvFybLI9xiScs6E3QYxJQ7p9ZC3hLLJ0xhSue5wj5o5earSo
         AqDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397679; x=1799002479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
        b=s7RF70z2KOnBVYjv/VkJL2UZemUti/Rf7lWH4qEooOmfLH/8si6g/CVYU1JX2hHqlI
         6pKgEiSkCHjODZ3By8OCVseYU0GWhikREnzGiY/eLTPbjKjJS5GsiR+1QFI+QRmBP1IS
         jFd+bYo6/MICA+5a5YMr6Lg7wjP+1Zu2idBnmlOJP4+W6CP1OBu5wSrN4d4AIbg+PmrQ
         k/h8MGySSzZ0OnG2h9r8VcmuTWkfrCnO1POBN8wHmfMp3jM0/k2CYAUQcGkh4Gg6CA+D
         0mcBxkwBPuztR/KgNmhvguvJ3C14jqlU/2iLgEqRTrM3iGMt3fWynxurq92r+89KCWI2
         CFmw==
X-Forwarded-Encrypted: i=1; AL+hErHLq+p9Q5BJHt/TtOKqYAONA77g/fw9W66P+XgjoPCK95c6NSR8XqL3a69Qxs3D0KezfsdzAgdQDQgUDAtBfXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd9fsl7Rlg2NQ9JaAScDmJpOAvOdPzRwegiykLJP3CnqGiLn26
	7vdfa3Gq8VwmoaZEGA8YeE+XMDWZFrx8hKrI8jHZBy8OjYxcLcqmP8nbtvIl7KWggssJyTup5zP
	guU1IaAV4Hdao4oc8jOySbHWOon8cPFbwiWE0r25UGlOY8bJ7uiK7ZNP3gbRAAkSahVWbM9o=
X-Gm-Gg: AZFdTZdCcAqskz4C+iKtyrVzQlSBPo1SC7Bnhv5HadmblrBCTh5Y8jz2+SP2uT7hydE
	uQQBczWGJrPibqerAhbD63ahrIjG5ClBxHX5SKJ5J3c1kgunZ0ocPMLgvbIFal0Ngs/WcW6xDv0
	6Xz6+Fi4b3sNJfuTdU4yCzIrtdZmQlm90gutgr+XGiyxfTnEOEqO7zjDhKQ77SNNndBrL1P1EVm
	blAdwdycSn4OmehyyqykuvuHyRB0Xxs6IomCjxXc2RuaQt9zBgCf+5TyT/ZdBrXxGh7MW9UmN1w
	hAPQKxPWVm+0JZlQPZaVfxpkQGw8OEsX8C45VnsICAjTVUO2MI0opjR0sCPk7xQL6xkEqo+isT0
	XRPDOgH52wF9wmQy6EuWPLTV0lKGoWSVr3DbjXK37DDN9Mptl+IxIPsrOIWfgYrYkuCjp7ZwW2i
	sss/lAOcSMz+QpbqUymxGYx7fuOv1Ud1Cqp03nLBUboVSemZopwuSTHcudX0YinhBcyGM3AX8p
X-Received: by 2002:a05:620a:17a4:b0:953:f268:d89b with SMTP id af79cd13be357-9562af7fff0mr3175992585a.45.1798397678617;
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:953:f268:d89b with SMTP id af79cd13be357-9562af7fff0mr3175990585a.45.1798397678208;
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:05 +0200
Subject: [PATCH v3 4/5] arm64: dts: qcom: sm8350: expand UART18 to 4 pins
 config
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
Message-Id: <20261227-sm8350-wifi-v3-4-855d557c8922@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1007;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dGZBJUJr67bWyB9wjmk36uPSsJMgKsH1VQ1XbwwsbSE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Wsq4MLXZUUUl9n/W8K/etxmeeD8hnvpOdK
 0U4BkDEI32JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe1gAKCRCLPIo+Aiko
 1Ug5B/4tCFZPN/+2iamCqx0wup9jmmVQVgMxubdnKEDDkpSjMdkaesUmUhKX7pP0c6y8r0zFxV1
 r+NaF4x/GoUExXpQTT3OLdRHUohoHoW6Y1CyI3QhleQjvOyhCrdkJHWfgJXT2meAbiJozgM8+Ho
 eKBtyn6zuYWZMsU6dyCMhaSyQPB7ZeIRkQI3JtxEfi6pIrbI8+p4XcTkIpA7qxHKgT4dimsihI1
 pThwjTMJSRcrSnpwS8N1+fL4SogSqPphFJSGQg57UmjeF8beO/T+tRiWMeM44dRyqqtkegKRBtl
 cFa389a+PDsosjCxG62EOmGPuW+4FbYuWhov56uqPBlKirBC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b315eef cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=GNmHCbt0ONPBLg8daWUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX4GCFnr4pXqkO
 5SQBvOigErS1lvU6pVWnk/bUsBJJpfGegvENzHMIGQXZQ/bTZcA8jL0CQ0sQyDmQEx2jCPrLjX9
 iekFR7fQ4zGexwDRqnS6JzB2sr+OUzGv8FWAIxu6OPAsI3l8nzoxaGsc19ygvAM9YXejxMsFPot
 OUfHYtZl/vufyNxCkD+f5sN0Xyzke3a9yX+J5FIcOeEGBYxCbb9924q5Pv7RnqQlE1N3nYKd8cH
 dLRu7yNtAEnJMW3Qfp/c3Jey+6yE76cPK6nt7VbaSN1Wfj1ZH4/b4kI3ooelPp39M8FK3K56MZ0
 5ZV9ggXvA33Redu83WjTwAo2iDMj/Hm73eacMf7d267EE52b4bo1CdHDKRGGvO/E6g1XUYxZ174
 CNS2EhljMs671ontwmygSj6Tu5ZlnDyr+NBpdWQ7uYKFLPG/CzkXEvrRsiy75VH6fEm8k4HypZA
 cdmQsb8/dzCLbEOvisw==
X-Proofpoint-GUID: sdY-zplwo-EFLItw8W-xY8HLK2IQhnvk
X-Proofpoint-ORIG-GUID: sdY-zplwo-EFLItw8W-xY8HLK2IQhnvk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXxvsX6iaIl3oU
 6TyclqhktB1PQRB936Evjs4rxk969x7fB9oOIiz2s4NAv939lctZnlRBvkxtLmhLbeiAs7pgTq1
 ROdYtGOmpXaIFd9XQEq6DY92xb8ShRs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

On SM8350 platforms the primary use of UART18 is a 4-pin UART (targeting
Bluetooth or other similar applications). Add all 4 pins to the default
pinctrl entry for the UART.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index a4ef0cd7f664..f1cd8f4aedca 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -3862,7 +3862,7 @@ qup_uart6_default: qup-uart6-default-state {
 			};
 
 			qup_uart18_default: qup-uart18-default-state {
-				pins = "gpio68", "gpio69";
+				pins = "gpio68", "gpio69", "gpio70", "gpio71";
 				function = "qup18";
 				drive-strength = <2>;
 				bias-disable;

-- 
2.47.3

