Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091760;
	b=pHXd0WNNWMqQQr2nprmWbdp9oMBLYQhhEFxjpxMwVPzmXkm0w4x66U9K+sqVPPvYGZBc
	 heZX6EcmTw4jRStDL4otLf1r/735hynnbDClJoJHRegN9WTfu9DM62yTSTQcaO/ZDvlhp
	 kxKbIBiTshGLduEUXRyGWvnPGh53xyrE3Su1tvd04AICC2sXoAKjbs0NjzmSLDcJ2yDeZ
	 GTzdS5mdBh8uIQ21kb2yIOE1i6M8DE86i+KRNRxdhXnzXuX3v8HCVoGsjZ9kS1j/mnefb
	 eLDoJBjU5c0fCzCAC9RrtwqXnUCSj1xcWT2Moke8gCVB6t4BqqzFzIPaUNYm7S09A0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=esyPvAPATQb+Nq6mRfr+4Ht+x7VZ6VcTupp+2lH0JtI=;
	b=DSX4oNfFEfhzYEVBMR+BGoGnuL4FCjoUjzelJPIdAeT+oVCXY6vPUtbxrzDpJBgh/Xlz
	 t7WSvAUloLIr2Kjz4cvrwl/AqdTpkIDcMxFUG80A5u459h8aUkq5sIb+VWz9xR/JFPWq9
	 uLHyzx/iwDzoSxlZap6tH+Lrl+KFhqPaElJxkKsPR9L6LF6wXqQgZFTdgPvVQZZ4fo3U/
	 SNMSnGpQrXzD0Q3ZlmOSVgbZm7c7GmkP+8sSF0p4CR8Byj70hJTjUwE5LzOyVt74Pnh4O
	 xvYC3LX4XwchUloTY7iyPrx9dDkQTcsptLWQwCFGDgYVPk42nf6Q+Y1rmcswutVtjJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtEb8cO8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uki9Xqev;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DB8606A333
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 05:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DB8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtEb8cO8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uki9Xqev
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SMRk3721818
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 05:55:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=esyPvAPATQb+Nq6mRfr+4H
	t+x7VZ6VcTupp+2lH0JtI=; b=LtEb8cO8mCBLgD8g7VEjAAvMytB/PXUMurWEt6
	gnoFBplhArQoLvTcWcn6rixsHbfxLtHu3hX7DBRKyvFH8sH1WqOaeIqyCdliGCH0
	CKpUCcECtWfpiOqGWkoS4s8XuuowAFo+WjmuhbsfRvIjWbpA14RSW4VWRWbt3sXK
	nVYXPoK0nRXUdJaoTj+SnPXau2/45ltO0Nsv/NU0pa8dI9dDIgPrK9ThJaEyvr5Y
	wTKmCtMfSa5cgsNL9v0OKMdCydDxEwIL2hbyuejvZIsaosG57ekIVDBy4TLbUIu2
	xM7TwioLWZPOtIkoF73Yo1h903opKjnpUuD4erKC3NQDOs2w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbctg4d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 05:55:57 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa164ef9bso1140284eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 21:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091756; x=1798696556; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=esyPvAPATQb+Nq6mRfr+4Ht+x7VZ6VcTupp+2lH0JtI=;
        b=Uki9XqevzXr3cu7DD9bA3T0Axdmtu+r0N+DXoQz47p/qnsyQBF3fJsRaeREVMmpES4
         bpGQy5anrYH+otiGgaxKTWmdSGU3FAJ0cqm+OSmfH1y4pc0hEZPvPaMWf8czQ0Z58SfO
         7PkSd93Qre29l5S2fILLezSGQeJhmEk3RrCr2tj9qp1kKKDmG1ZI7lWlnwS4Yeb4vGfE
         u4zBC28hfSuyGpK6ee0QZ15oPphff9u9XU56Bk5XRMWxsFflYMpUGRm9IBr6Xihrn8pz
         oNkl4NXdP+WhjKbFf9xUZtE9Pjjv+WbWbOUTQ9Oy+auFW4cmxaD9+WMqI+f0kcoKqGfJ
         fyCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091756; x=1798696556;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=esyPvAPATQb+Nq6mRfr+4Ht+x7VZ6VcTupp+2lH0JtI=;
        b=mzfsokxFiSAUmXr0DwkPoaeiCYhWWxnvzU3/SwJ0FJixlgguf0F8IFynu41JGbuChi
         TfnYxUCtPsSQ5zzUVD9c+JoQz3gFRIWCbYzUwEFh66jfMDKDnUHGqHNdeEK6T+ExprPQ
         OtLj+vlXyht9ls4tAZa39dY08koS4FPafHrnHN9rHaYBQFMJ6icMdvs9TgTSxuSJ5r6l
         jcM5IUPS+g81r8LIR16LQIvLuN1VGUQzUgtG9Q12W74lJ1EPVCj7s+PGQXOjvIepLMkE
         bYXzl9L3yn1o0tFv1Jj2PvnFAkCkAwaYTLkISEKGM5CVXysPA0tG/RUrYiyPK56LbuwS
         Nq2Q==
X-Forwarded-Encrypted: i=1; AL+hErEI3yvux+rfWE8wrCt8cm45SPDLx4+e3BP8Jc6A1ljrbgVa1Hid9cdK8yvVVb2Vxs0d1cp3C7oILovR1YF4gi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyybaT4DNBUwRFssMHae1Uw8Lx+uiG8OpD7dBHtcV4iU5vGgQY
	I8za7NvzEjB9eCd2EOfcUfV8Jc7xy+JBfSzydHITv2aLlJZVLdNzdtTIu7Mhi3/cMTTAISj/Azh
	Fu7xEI9YL9lyw7ZR6s67luEjjrBweCjcuEqhRGbPUnWmqDOqeUf8b1yHkb5gFr8JfSEaq+9w=
X-Gm-Gg: AZFdTZfHRFBm72iORtFXhIgN3cpOYwDs9zcWJMQoYD1Ug+C0yTI5yx6bRudmDaD97Ia
	wYLXDOwaw+NXqm2Z5a/7onZ6F/wvcU8j5s6SRbeib0v6Wz5XXgxUNkAt8KytGcI3M94l6l2o93/
	raK+CpuVYlvMjmW43VYiDCc5HI/UnnrX9HqtgjLZ/UumvzuOJEW85xFrM2EHweXtM1ze8OB5Mbf
	jHJKRnCCH7eE0m5i2G9qEIsprWfunEV/RTTLSN4z1JKRjGyPFsE+KrvBTdWeb2o2XQPMLGVyG3x
	4yHgMnslmWi0Qazt3exUxTq3y+ShlIGXvWSVIii0kRRwf2f8aq5KXEq3ZUvQX4RJPfw+HRyqjO4
	Bln1QMEIgTxxrLLXYlvRjneq1T5SADPRDqERaJGSkTVvQIMYRRUBMTWpS6xDFyb9zXdzYejYy6+
	b9CMTJq4qA1c+sq24=
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38b27895f0bmr10621014eec.15.1798091756439;
        Wed, 23 Dec 2026 21:55:56 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38b27895f0bmr10620965eec.15.1798091755914;
        Wed, 23 Dec 2026 21:55:55 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm51160905eec.9.2026.12.23.21.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:55:55 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH 0/2] Add QCA6595 Bluetooth support
Date: Thu, 24 Dec 2026 13:55:48 +0800
Message-Id: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOSzLGsC/yXMMQ6DMAxA0asgz1jCFkFqr1IxhGBad4A0DggJc
 XfSdnzD/weYJBWDe3VAkk1Nl7mA6grCy89PQR2LgRvuiLnFT/CduzkcMtoa45IyMk0+ELVubDy
 UMCaZdP9NH/3ftg5vCfl7gvO8AMF2yeZ2AAAA
X-Change-ID: 20261224-qca6595-bt-support-21fac1145d0a
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091752; l=1223;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=PwnekVCH15tiUi2WruesSlC0RVOkiGSoCHB2ybBATUI=;
 b=LLqIi08OpkOG4y/mauNdoD5slYEOIgG28Nfv9Mu0wDe3pFpOGCY4zi5mzI3ftXG7+JYklBH60
 hucWGj25O24CbAtxWC7e3hhqmG3dMm2NY/mTepAA8SUWdXVCpP9bgjn
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX3GBfGqYvl6et
 Q9nGxdXTkTKJ/cfs8wOlPeuOxQcIx4ewnCEP1WAsKLKz8I6oW0KlE+de8+x3z3+Vms4RsD9+CHr
 UzjToXKKbu59lk2BpKgVdL7l7Q87GTw=
X-Proofpoint-ORIG-GUID: NloaoBQ2cFm4OU3zne7XXPOxUznx07ZC
X-Proofpoint-GUID: NloaoBQ2cFm4OU3zne7XXPOxUznx07ZC
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cb3ed cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=qDYLbBkia_Ydw4uMt0QA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX8vqSoDFUol9l
 hSlXSlHzKcjgzGmGsCGbSmc10izShWNnQ82HlvPN6JKTFmHNvumLyEiFCOOfNvG7zmSWf0SMWj9
 ArgRWbeHU8KbZW2rXVZWOiRYEJe0yAf8uh1j3wxXTlq7dAi4X6tbYmElynHOPV6A3lm4qUigmGV
 5dWtHL6nWUVAffDBlYpSWuiDp2duy3LYfrV3owtYVbgdQpv4qNTA8Fouf0ljA/EBATplFUo+EAu
 emL+p041qGPQlPeJqEy+0TWbHnBUsPda0ahBwOu30eNpdvlZdHF4r/a39gurrl92bDlLnwSJ1yg
 GypRsuO1BOJzNdjMCxLkD57Q9joBU59QftpKSbc4p+dQ0XMq6aQQvghu222e1X9+M1onm/KDgIi
 OEPti5TpOWrXmnl3ASDxgBL6Nne6uKEjfprXgHGNSkQHDutnj+mGiJZ90bYPr0pDXCZK2tFNpyP
 S8HgzBriAUrco4iB+kw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller,
a UART-based Bluetooth controller in M.2 Key-E form factor. When
the PCIe device (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2
driver automatically creates a serdev child node; no manual Device
Tree configuration is required.

Patch 1 adds the DT binding schema for the auto-generated serdev node.
Patch 2 adds driver support in hci_qca and btqca, including firmware
loading with the "gn" prefix and wideband speech / valid LE states
capabilities.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
Junlin Zhang (2):
      dt-bindings: bluetooth: add qcom,qca6595-bt
      Bluetooth: qca: add QCA6595 support

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 44 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 14 ++++++-
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 21 ++++++++++-
 4 files changed, 78 insertions(+), 2 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
--  
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

