Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397677;
	b=A6y+ZE4h43iaKtFQdqn+5TEj9NYGt2GRcN0I3tgiiwQlIruy24nm9sXXPc/R/ePhroGp
	 n9Njp2+m6rusYeGN076lo7ezt6c1CB4Is374OLqgvCZyg5AkInP9tZpT/FzTiIKr+Oua+
	 ZtaMLJJpKU8RYvfb4AgzddHSh7FcR7f3jm/ZYXCCWX4AdJPCFP8UjebJoPTZoZ7yVoH5X
	 JOdw96Khf3WP4fJw62zk7PSoLwE8hAuO+4SgijBG5saAbk8pGcTOs8a3IcS52cpWq48gv
	 nLZ2Q29vuywfkKngWyD+fQLUtgO5ZsdWO9GdG4CUWsfvw/a/fTSrlJ4NSeA2NSE9nKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
	b=4i2RdQbFTpBJ5Itf8EdXzFvt5JzAlm67LJlIDRYQE/gGUViwXCIdaLgYQeAkaf79YGlp
	 wB6yHVQ1aNP99YFUlXRtwHqMKMExRIkUY7GiGD6/ymzwjFAhui2fKJBHhNNr29jQEnOXw
	 f0NmwxhRa9M1AZk2usXb+9C+r6lYfhqbTphIz8Qp9taUAhlBqUePAnrbEj5gqFX+Q71Ij
	 1Cuyc+DVcYtxA5TgY3lv98ls3/gyWm+8Lm0qKcBVRkGoAuiCypTOYt1cfXrmV+gJu0oIB
	 s8+M0MhZMaRYcXkmXcofGUNY9aaMr60B8N3zBoHA4wSf6brGAo4wcZJlH/mGHANdodw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFJ5wVlL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcC8qiAU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5DA606A682
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E5DA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFJ5wVlL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcC8qiAU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBm5vS2222311
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=; b=CFJ5wVlL8dhx4Cww
	TI20g3e7dl7FLxDv185qBbcmHEuV6A88pL9f7qQSsdMJgb/Nk70hE8iU9hyveT+j
	YcbkM0zpWPNw/noQmECM572kFGbbN4DvwUuA8wpO6FD/DXUNyK0kJJff/8zf2eBs
	663CZGUQOIDDEMnFD++pnRsKbX926hW2KuwFeqdJWqwy6CuEavembS6q1iu0Xjo5
	JnAtn/56cDBo7eyqW+ciYU0AMhBcMHIvI67mLd3R1NHYx091OgdOOhcUlFy4Z8Gt
	9QOGtbytCbO2cmoyFdkQkmaAUE1MCCwjL/BNEoW794Nhs8wAgy2NpiO1HZDBSrZw
	xeeJrQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjtust-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953fd87160fso32435985a.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397675; x=1799002475; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=FcC8qiAURou9rVUtqT1exAri3wPfe0ZCjLOhjLPSgr3qRnzWtKvIc3siXVcHdaWUS1
         5VgBTZSGF8toG137Fxr0mDAlp7gvEe7dqBmW/GAytxS7ukELJ2oWCmIktt5Dh/dEO3JO
         4yzyFHQl0FjUK0g1RlK2q7CEf5/x41C5sHMeHgaGT1V+dH2jlM8ZJ41umqEE8dJZ5juy
         C0DQnKj4G56JoS0ffQAIfrTF3w2zTSLsf82FHBpPLgkLVimmizDWp3uIFWecRRHCTpGm
         BE35CJDBGkWR5uMPe3EnZbnR+ZGwuwZt6CARN45YhPA8cBvZ2DdfRD6U+plcIgN2koog
         GoaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397675; x=1799002475;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=AB9JPzC3JPHAqVSxzjVd/2ziyPEBYbZ/En4WP1InG4a0e/v8TjfQVsPuMWze/uiuhJ
         EQXdpCipsCS5TzdPuYGMfYKNyXBPbCZnvarnYbYH/aVDhOE9XLA3kvYG8xvdENhG0CVf
         xdoUJEkZLAHPEWyl4kDGxBcjAP9KjYRRzsklQiZaJYu6lwk0CoyYF7mQqmGXGvhxkwY1
         /aPw4KmqoCvbrMiev/fC85gvKMUYI93Dn2EqGsP4kR+AV+/0dhxuooz/HjVtSt4vXZPn
         WEQ0PhBYN/g8gMJgua0EKDPlPvJl8eTWLvHBkzrMQ9XZf0b5BVkGjBUN7PzWoxG+jXGw
         mKPA==
X-Forwarded-Encrypted: i=1; AL+hErEWMa0PDzmx4YF0tXpB+Ww6AbwB7qMBKX93WxzCDheZim+9CX6E8mI9ll+hFMVSBOumJSOUi1qz2aZMDXrfOsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzkrPT7JIE71iUeDEcqleGcp5Bgk5uSKHJQ/wD5DBcJ+7EyzpD
	SX76Ayt2nZXVbIm4w78AaDYEziulOCuwRPYLcgw37BVru5u5Az4gaFxwlRSyyONnXl/x0iOxwnU
	yciW34ifto4U2GzyJUb62q5mU8zLcnsbAhRBt1Yd3Dkq7UiTvd2CoeJ4hFFGMcetCuL5EtTs=
X-Gm-Gg: AZFdTZc32mXCmtYfsB2W/1mgw++ZEQ5C/n7HA0cFNw8gUnM6DUDSCoqbpArLWe3J1T3
	/RNLZhPN63y1+43O0JJV+wUK2BTqk9uugH4RRn6c3j7VTXpdgyyTTb/ZKAklY4bdy1oTnhSnxZb
	IFWntR+wbjxGP/8fgKEIUEW9hTfWuovDWIe+lKZiNqy7R0Q8g6SCgQCU65PE6Qjm5KtCgMJn9vr
	4QPx4zMviSK48HmFS6fLrVnNNpgbXDUWEyyzNLE58KLbsca44fooPEh+xU7s/4BTkMUMQhhd/bz
	W1UaJEd/ii9h1xkjt8Itchj9rERfVCZKYTcjMFfWlH578OdOyQEWBvl+IgovLPt1bV7JuV+hifp
	1P8gP2VNiwWPr9kAjKiWgi7GmjMmKIVb1A2blx7q98KnzAbtn7tC5Pd5mB2OQrW7Tg7o3IXoCBF
	TzCx/Sc6j73bvGH3tdEI+OPpm8P+iyXF6SMV2eZ75oX8tRuwG79pO7FhOKsuhNAj+7QGmonzWh
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266736985a.1.1798397674880;
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266734085a.1.1798397674465;
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:03 +0200
Subject: [PATCH v3 2/5] regulator: dt-bindings: qcom,qca6390-pmu: document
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
Message-Id: <20261227-sm8350-wifi-v3-2-855d557c8922@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1118;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=kp2cEs3gvYn2l/j6FJ5knb6J6fzCy8eVhPFz/NZQNm0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7ROrB26MEHxbddAwc+9rcafCXdVkje4Lz5i
 J0sF19fEDmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe0QAKCRCLPIo+Aiko
 1cfsCACrCt1+S/5P4RMVCR8iB3PXHrc35jYeWKsR3Lxx7UynZR4k6TW8QBC+43Giq4LluXsWNMC
 Nt1VAiZaDSN6XaFYCKiVphT9ywWkfIl6/q2aeek8bzua29yFKn4dxOj3BPHBKTivkzyeeuWvjqu
 DD22xJEtDWJE1VQYS1x84p9L+RAhtCnBo37pBn58+4s3UsFiyPwVCYsffSo6xMdBKhku5Vl+1Do
 oNGlZiLZMvVQvPv/WWpbX0hK9MpuSvRAPDFog7C6IVTwBAMrSVmsPq6KR1xPmCMnou/zHX0NaRN
 RRf6CFX79EotkW8ERQEwr1iU5sfU/2QgwVudRWNkc5E0xj40
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXz++A3OqeNoFx
 Fx5HnFtbs0yMPgVkxUn/psALOMbcgJgaeeBO1hNBt3Hd5MF478od8iluP4myshIdeJwW5p/VXxX
 R5YPM/4VIsi9e3eNa6CAPLsvXDCdCmM=
X-Proofpoint-ORIG-GUID: btxR7rGIxLjTPLsHajCXC6FyYNrZ59rN
X-Proofpoint-GUID: btxR7rGIxLjTPLsHajCXC6FyYNrZ59rN
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b315eec cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=_jZoHPq4qSgluh34qd0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX2xfziiRqd9Tq
 ZTWOWyaC8DGNfLM0aXDs2Myi2a61uZ6XcIJ0fKpf1RQgDb51JeU0Zk6xmpWvoyHtLVWJe5opDR3
 NV+NqjZFcvGabTmpl/IPT2zyKQw2Q1y1FPs4xbgdS/bkWu2ApSeFL6nP+P2y6dYGxKqWmkwJ6ER
 u/Ag8WcD492jagF9F+EAFj9frx35Mtbcs1Yu1iRiUus0o2lzpkSD/YBvuUVGSl90bB8JQthJmGD
 m6rKJDU6/tt2yk1BTnw0VHC1A8ZeAmhSZ9Ms55warFDpWMQOc+7KxNw8fPj87hJ45/hZpZ5RmNU
 ht6r2DxM7AHZYBNGtnlbasbPZhQ9W3WfaVvk4bmn77cPhdEU1cAIEeQc5Zk0ieP8tKfFKijCBkA
 l/QpiOnadjcytytKFyCrKp7C07blQDIbEo2KsqcVbaWdEg8i3RLnlbqAGkLmQmFDpxJan7zJFXo
 G+noda/g+aV+pVvg7Yg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

WCN6851 is an earlier version of WCN6855 WiFi/BT chip, compatible with
it. Add a device-specific compat string with the fallback to WCN6855
one.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
index 105174df7df2..3d3c6fa7ecbc 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
@@ -21,6 +21,10 @@ properties:
           - enum:
               - qcom,wcn6755-pmu
           - const: qcom,wcn6750-pmu
+      - items:
+          - enum:
+              - qcom,wcn6851-pmu
+          - const: qcom,wcn6855-pmu
 
       - enum:
           - qcom,qca6390-pmu

-- 
2.47.3

