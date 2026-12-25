Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164588;
	b=uorKPTFFrpmaoOD3XAqBCBIVixrCKTiBv9O6z+8jIMgrL678jeg69DmQTe8GLPpiExrp
	 CfyWmn2Rgq4MYRDXq6LdMaD++Oie34fRIyUGvUGoaok97nVtVJqE+8HB1xPMoo6HkiL2u
	 vvJBnRF4jJwMPVXLFwEUqX/grX+/02MKDigVHwv72yTqIDLKpcjDHFCzax8YnYVrY8eK4
	 VZN5sebkn767MFntK7mvO1q6EDpiPyORTMkzUcOdD6XPR209dPw9qXL7HX55n2K3ygo3H
	 a2CyEbRpDj1PafGqFWKyDpL5GecqkfFQWhbGk5L+/kAfkRippo8PrzPg6pKHTqZVKeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164588;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
	b=QQxyjmkJN0u1rjIHfcGnr+HEWTFZS5eryVDfSzCmfuJnGBj/AfaI+S/2hkhshXn3JOVO
	 e4o7cSNG60wSl5iNMyk8X9jgY6Ft0eQLL/AZcamUmashZRz4T/UGFfUBd7cSD6nCnDvav
	 R3LEfFqrs6dMF2+7L8VsQdZ4Fnl849bX0Mttjn5qYZS6lbZI8Hu0eRnwpAZRo39HPLglP
	 rrAnzafjn364OPk/ier5B3cm711u4TBH8zIp5PGnaJHMUJRtjdK4Ffmpy9CrUBXd17s7c
	 AIpVV6RaarWuGJXCepA0vsZy5TdURdOoqpqNWpNY4JlSnDVMW87ccsKsebaDEy1ymIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nUUAX4rj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPGuDB87;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35156606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 02:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35156606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nUUAX4rj;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPGuDB87
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0RHhR1641311
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 02:09:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Zt2hWSSoj8aTbPKwBao9Ic
	Ezc0o6r/2RwALNUaQDSlg=; b=nUUAX4rjWcw5scqvhLQVY/oT5hQHuIZzDM0ZDy
	kmDV/4ljGnJ94mt3pdB7IfUIrMrFdbh7/cSFFQuGjXAbn4n8ry+vl+BQzgSUSxJH
	cIykOzsI1UJjZy1W725isAwuSOBohQn6Yh8X8vouY1z+qF7ZU6+q5gp+TQwMBWLt
	bll9nCQniANsItcLdGcztR6cYE3IJXACMWiyHXbYQrObf/kzjJC3QqbflFOAGazb
	xRvTINNb7L5ASayz9SHpXXMfIBNv2zcj5I/Hh2pxQ1lOh/ZU/ndpE5k8Wt7OoQXS
	L/9/rnoAygm3o4X09kErBvkfooCuY3yrwesM5k/+pABrknwQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfgv1c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 02:09:47 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso623458eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 18:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798164587; x=1798769387; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
        b=SPGuDB87ryAVt9OoHAZ3B0oQPAK0k2TF25wZ3SQIKqDvYRDuxcXOrK4F+gJLhilm5L
         DmQIrtBkTMR9UYopAQsQ3cskZeS1A8DyREO63AMZHqaw9HTXUBzAJPYidNaEQC11yTOD
         vNiKhFvO59ZhdNKp62qjQ78emFKxIw9LFf3vwQ4LpBHpNUNHs/kKkw2YGwaIK44V+iL7
         saNvAU5zpE00cNtVrtxi/nI9kKEhe0nos3yMnKwPqEFpfU211Rof0MaRFENinLh4BujU
         Io3uwe9pMvSXOAYju9wjr+J/U5iF/aSSsLqcP4sr6k2VymhOtRSlIb3M8FSOKOrY1Ydc
         OI0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798164587; x=1798769387;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
        b=FP7EJIlniPQkaCuz/yvasQkrvAjkrlLM16yJBZyMj6HKyR/CaVwou5ZsvYU4B4D7yP
         M05tgdQraVUddR3C1lYvIfa6Ditfe6Ve86L+mtzukBACmdkjTTM3knsMDkGp3a2DnIxP
         NlfwTaamV+WYw4JRKZYLMCwJYhoMWeNkvO9FZZDT+NZyGd7SkXKphaZHtUfzK0RIVFOT
         weV3xNPBH7Z0rTX3VxhKH70ijAUxoHWGaaSy3WIIvzPQ26nytS9EWUhrvLbVQ9Zb9Ft/
         4xhXqAL1DNOaJt6PMEp1sgBuBj6CsFPgL6q/kf9GkFsR5XbKIS+LXX97Dj69BkWyYQ07
         sMXg==
X-Forwarded-Encrypted: i=1; AL+hErH5YTEp4QQPLBChMKV1JWNH1iZHkepvduDu9xeX189s8n72nAUtjQRCgTrmsUoRrM76pxY0l/Bdagw+ptW5Ph0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFez1pv5phGbsKg0dX/ALQVmeYLvPZPR/D4orsG/baJkYn5+LYI
	pr7suagKiQWcl8qBxa56xeUtJawYG7EirYR92k5AX/u+NTjqNF/+f/ddzryL6UScKYRgxrQ01QM
	vhynyCC8ma4mB1yDm4HZSEPDk12KU8n33ZCVeITjSl19tMNL4uevprlABWXvceAvV21XGANU=
X-Gm-Gg: AZFdTZc5AMiCkIqa9IMiXehEgwICw2aEDojXDkaKkbcSE3/jnRgRpxNJnzyN9EvYtZz
	datTjiWOAx/8ouUFSdo9VayTNr4tTAP2rnnYCWI8Aou4/LONgWE1m9fY8rtcj95FZT5QrEya411
	1C+KTK1JIHM8Ve4AWw6IRs1CqbICmyfOf6eSr+mx10ICWy45Z1VIIB/vB6OH3q8Mukaqsts33Uq
	I+rZLkJMXYjZbMbF+DwQ2O7NOiS06MX/yUx7zVqVJEl5xFNrga+gDAiT1DqZG0AJIHOHx0hpcTI
	ngaKwgxTtCUIy59d8kqa73tlxG+DtDCW28HzzxykfWQbmmAvtPfLhoITJQYWuMyjaIlqGz0hNtx
	4tKaaaKgukLp0s+OSv4rsGYp8x4GQIbTV+KsKpgVK0N9vQR0IKzekkS5+3XsASClMBhSNj6grOG
	bQcftpdv99RvRXWPo=
X-Received: by 2002:a05:693c:8844:b0:38a:b414:e22c with SMTP id 5a478bee46e88-38b18357f2dmr10559603eec.14.1798164586587;
        Thu, 24 Dec 2026 18:09:46 -0800 (PST)
X-Received: by 2002:a05:693c:8844:b0:38a:b414:e22c with SMTP id 5a478bee46e88-38b18357f2dmr10559572eec.14.1798164586018;
        Thu, 24 Dec 2026 18:09:46 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32218520eec.15.2026.12.24.18.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:09:45 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v5 0/2] Add QCA6595 Bluetooth support
Date: Fri, 25 Dec 2026 10:09:38 +0800
Message-Id: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGLQLWsC/4XPTW7CMBAF4Ksgr2vkGf8k6ar3qLpw7AkYFRzsJ
 GqFcnds2JZmM9KTZr6nubFMKVBm77sbS7SEHOKlBP22Y+5oLwfiwZfMUKABRMWvzhrdad5PPM/
 jGNPEEQbrAJT2wrJyOCYaws8D/fx65jz3J3JTlerGMeQppt9H6wJ179+CBbjgVkjyHQnhBvMRc
 95fZ/vt4vm8L4PVngW3JSxS4xCgcb01jX4hyW1JFkl1rVQ9gidyLyS1Lan6XSupNQaFbPwf0rq
 ud3HNLUarAQAA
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
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798164582; l=2680;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=uzQrrxymc+pglktZ5jg2eDuj/vSg0W+k+qry/vaJCo8=;
 b=jZaSpJw0c3tVCOX1ysIbx4Po5rHfQz7B2XIOKX+BPHaTkRydsxapwEd35GIOMfIMyfXXupJbU
 4q0LYvX/B2BDHjSF8xSbUcTlrtG9w76MVBqOMGAu7ToxMt496KmBz2+
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfX4j4pRSvYw8IN
 EJHlEpjh4LrE7KIioyE8eeIEYNd8goimGJhHm6+PE6dY7paLb6orT5ssN648n/Hc29mXbdcYGut
 YzMlU9ewkBqmwcIWlYDdamX6erv055U=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2dd06b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: 8qL8GiT_LJImIeL8IQ2V6pBX3tILEGo8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfXwPkmjByWgj4M
 1GrDFPwxzdPv3EIaaRPj1XctOFKadz2ZwJhHt1teI9sSxNGj/mTSuAn24o7/XqgsVtGLQKugoRC
 MlAcMyWndDz4shS3C5173OnZ23EGFksUNcbdthjJHfGCaGjLyUME3g2zKiyMC6JdoYVTvkRDKE4
 SVxUswotNEf/nXG70W23t4QQUtNvN43TcTUGVteCsWNVl8MhM6YPUgAV+ZyF+xk9Wwk4tXsAVU4
 2IJbjAGCpQUvsYGY5tp3/KePKyEmGn3DQLBRHWBCGTJySSGqhDlGqfYIrnOO48UghZvd2Xxb0bD
 WJ+LXzP/otXc7cT+azMtfF+zFFvO/GmxZElMUGqpVtKtdLAt4trbkA5NhCqqwpww1went9eIxaX
 oEgB8v+rUJvGrnr1KMBwj9LP9hENimXQzaMQfd5NU7NpT5R2Zu5qIEqkVS0y2GifkW9m39DsEzf
 XK3FZ4adF5OYttNQ2Rw==
X-Proofpoint-ORIG-GUID: 8qL8GiT_LJImIeL8IQ2V6pBX3tILEGo8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250008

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
Changes in v5:
- dt-binding: fix subject prefix to include "Bluetooth:"
- Link to v4: https://lore.kernel.org/r/20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com

Changes in v4:
- dt-binding: remove firmware-name from example (driver auto-selects NVM by board ID)
- btqca: read board ID for QCA6595 only when needed for NVM name selection
- Link to v3: https://lore.kernel.org/r/20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com

Changes in v3:
- Fix hci_qca: add QCA_QCA6595 to baudrate change event drop/wait switches in qca_set_speed()
- Link to v2: https://patch.msgid.link/20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com

Changes in v2:
- Fix dt-binding: remove Linux driver references from description
- Fix dt-binding: correct firmware-name (NVM only, no qca/ prefix, max-speed 3000000)
- Link to v1: https://patch.msgid.link/20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com

To: Bartosz Golaszewski <brgl@kernel.org>
To: Marcel Holtmann <marcel@holtmann.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
To: Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Junlin Zhang (2):
      Bluetooth: dt-bindings: add qcom,qca6595-bt
      Bluetooth: qca: add QCA6595 support

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 40 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 12 +++++++
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 23 ++++++++++++-
 4 files changed, 75 insertions(+), 1 deletion(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
-- 
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

