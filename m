Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097849;
	b=UvlvdHiqmL6/8E8MEfhiaZSWAFPx/CIUEg9snZYprt5A6uUTxVFbJhkxuhyDlX6uL+l+
	 XNdR0b3K3TaBfmmHD1wxh4AFGtNdBmZvUqjC9j73QhFgm8/oxGTHIF/u6cPy1q+iKzQhf
	 GfIJ2SpBnrRYaasBsX288xV/QobMqANZ8pMi5trCYLKAT+p+wKnwye0ot0ecy/UqGfxDL
	 sq5hCrG0jnHfJH03GM5Gh9zLDLqnHZs+Xaq+X8h0LUk9bn0gRqeTcsZ1G1uTnjK1Y4Bz8
	 WGGN+VEwnmjg9381w1ogKnXfj+oux8lurn1/YIuod1OIUD5TUhbnOmx49iis/OlSsGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+xGxQAep59smtB9elWxDKKmLZNCCKaaCqcu1BLO58L8=;
	b=0l2QO5afd5tcWj3wi+sUWh+jh0B9a9JIFMMZ7o/9+MBwu0kNjg42Rv3VidjU787flgxE
	 i95B1TpnMt5DMqumH8f6qgYmx4DW+48rExfAp3kZ2BbxUt+y6B7spuswU6Cd0C40PtQ91
	 EJwcLU6b7LtkhHUZ8HKoG8+BgfEnE/RMWfvvFa87csMpfNdoKJkPCUJrmwsM+xAdQRn2U
	 KgOO/uKFYKZEsEsLEp32Emj+KanFVFXQBp4cuT5BY5hJXIb83+EHqGIK3ew3LzL6n7Ioi
	 5ds0VZQP5lXzskPWvJyZZaK4vUoWL+xpOm7V6pIa6bBMgGxKIy1bVNocQUyMhRVjeQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PO8nf78X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYFtmcyk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AF1606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 07:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85AF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PO8nf78X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYFtmcyk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5STlb1470585
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 07:37:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+xGxQAep59smtB9elWxDKK
	mLZNCCKaaCqcu1BLO58L8=; b=PO8nf78XtyxV4nehphtGzVqL1TBCp8JFGG49/o
	CL1fmW/0+ohhanelbwktPsJFPr6hnCweo5+hhLQ2VapdngFrA9Q9VkisOa2w1sSJ
	HvJjY4xc99fjZ2aiYzDwxJTcAsgjbiseUm6QE5cWAoIpLo2HUz4A4z6JhibbEb0c
	NQEJ6vIk2QbEmU45BnS8WP/ZxGgJU9tJGfYoYh3ILDe4Pi3g0JBlfdMxJKbnl5HM
	QqEk7GXCDq2JuhVDazDVNBvWc6MnW0B3PyGVR6OJKSVRdQH94N0bTHfZXR7upS17
	2Bv5vAmdgtWuOkSqJaTOpKotcCM/XD73G5ShxxnO9pTp8eVA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd959u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 07:37:27 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so1999573b3a.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 23:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798097847; x=1798702647; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+xGxQAep59smtB9elWxDKKmLZNCCKaaCqcu1BLO58L8=;
        b=kYFtmcykxNBtEF5t7fG9H7HL7jGviJZjikPIzp+GhxnltbkiQtFZUKegWj814ulPrI
         r90qRoou/xWevjujfvYuJbS5y/aRFxtolnZfrFxDsJssrvySTvau4Bd8QD8w9rrQd6eX
         TWKJj76+PALrGy3WjZKqbjk7ulJ8MgogHPinL89PyPjgces5fRPqdQsxtzFsTbofJxsh
         MOxzMN5Z+T+SJPeVnJ8CTEqJW2GinKZOMeUoY+xbVhLSGozBFmZRM5V4KitPKbO3CZqx
         zgclqkPHaSiLaxvTA5PRVcNIV10yljM9jmh1F/SbcocIeblF/ghfWof9Iv1ibRgfRFjR
         Rfag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097847; x=1798702647;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+xGxQAep59smtB9elWxDKKmLZNCCKaaCqcu1BLO58L8=;
        b=haDq6rlB97fd6nHYg/J+ek2cPCbVKJZbGCarjK/32M1t/PoDk1AtYSaTzKzN3fUK23
         PfYjH5INM9KkCYyVRHoI9XxthJF+M4JZMMCJocjjZKEtBEXZ4pCELR1D5yVc8xArZ91U
         wl/zYQz6/7vo/5U5IKb6o3cUaKZllpy0R5fytW/wSzgO46pabPOLytcMKeLI3d4FtA6G
         nO2czfaH29yJPcQc6/GtqXLy/lNqNJCAEnJox3S7tHWIrTedq1eDHKmcWbfta9PPClG0
         f0yTnCeKpikAJc/zcpyih5TR7RXInTNvkgMlzjg0hnP9fSm8aMhYVPwmyOf61bQCBJf1
         FpHg==
X-Forwarded-Encrypted: i=1; AL+hErHPm/qCSJ9BgJi5bYHLI1Az9p1pUOt924JNlZhT0xIALqopFA/MtKvyBdMB86x9QxWc+rp8ihrdUHCi+qG5dHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uESSAkPygQ8yHPP9rUVWhOBd0YFJIp+lW/a09kaxVXSj7VPtVpf
	6Y/BqFuh0znbnxZAOkI7uDNiqV91JmwNx/UY1CuMWB03KsgGQ8a5dUVwAYg3MikqL+da/vOf0xI
	vsLxawRIaAdyJuwOoxpHAUjOzxWW9PfXFj3TH38lwxd6U1loQrnadKTScOzcovvmnYgpKnATBeq
	Gd9BU=
X-Gm-Gg: AZFdTZcyptul+A3Tw0Q02G1PL+1QPmT9+TE7frYSrR9qsA6fz3trIYKEXZmovkXbgSB
	Ip1BGTTwEpWk+1+i44Kpuzgwbv2ViVEhfFI12G+2F5Jn2YE8U0pOFryQHckyzdMeNGwWegLMfBK
	U7OA8OxGCF9c5IO/0sfmjKXZNeZt4m3CO0KYviE+kNsQ/VVbuaUSvu5fgVuTHZd0Ym04rZshxBf
	B37zVJFKd3QFBDds6hw8q4gAbaoRgDTmC4GwH4KtgnKdGzYQsNZeAWsvbs0g4RvgI4yJ2SDoRVx
	JLL4QFXrMauwqZennsNdYU9r9jrQzZpkUlIhjig7NEjBjME11gFNc3xPOv7Rf+JlEx0UqWRymNV
	pyTpRbxubrbTG02+Zn5419fBTtIIcIBDMLQClxBQHdWVKIsUNTJQxKbqm5NNKbEQCb0HQLthsbY
	RFaMW2ZfPhwf+xW7o=
X-Received: by 2002:a05:6a00:1c84:b0:8e2:1ff5:130f with SMTP id d2e1a72fcca58-8f274dc8750mr6532627b3a.32.1798097846948;
        Wed, 23 Dec 2026 23:37:26 -0800 (PST)
X-Received: by 2002:a05:6a00:1c84:b0:8e2:1ff5:130f with SMTP id d2e1a72fcca58-8f274dc8750mr6532614b3a.32.1798097846472;
        Wed, 23 Dec 2026 23:37:26 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm12603126b3a.34.2026.12.23.23.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:37:26 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Add QCA6595 Bluetooth support
Date: Thu, 24 Dec 2026 15:37:18 +0800
Message-Id: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK7LLGsC/32NwQqDMBBEf0X23JUkVcGe+h/iIca1plSj2Sgt4
 r832nsvAw9m5m3A5C0x3JINPK2WrRsjqEsCptfjg9C2kUEJVUilMpyNLvIyxyYgL9PkfEAlO22
 kzPJWaIjDyVNn3+dpVf+Yl+ZJJhxPR6O3HJz/nNZVHr2/glWiQC2u1JYkhOmKu2NO50W/jBuGN
 AbU+75/AQ3dzqnNAAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798097842; l=2000;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=DlNu8uvUQ8rDnfoiRwslqtFj5fVWtyPmHPzZbdRUm5M=;
 b=3I8vYqzW/Vewy2DVFQic+EdnM+pifkfQBQf+4sz6Vdf8cdORQn8uvjxnw2We2k8sJf40df03a
 matmWYK7pZ5AiJS59n4l3LMMeZsUgCeKeMi7Jk0+D32OaJaIeiDW/o4
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-ORIG-GUID: ttCdbLR-WL2bMOc6WlMFUDprPxp5Mzl_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX4Op+AOpkkgs+
 TQwyFF8UUmYoSSCbNBAGodLyCDwjiJbNSWBMPUeiHp8Q0pFpWgu1v9W3yCyQAqi2dILB2sVUQVr
 ZmXc2/K8xTB8tlrAhHKgBpQYlZFHsZOYp6KhffCw8ZSxll2ZHNYVNx5b8e2HcjkK/lsdMRQursI
 FBD7gvzGyanB37m56Pli2uzaWCjyX42WJObKiq0jfOKTyEdpSC/GM4fEOj3FmlUwKDwox53z3Xd
 k2JFqGqhhb5o0zoq6JhyUoCP6QWb3lAmVhsrZksmy34dFFt9XirVMYsGjwQGOWNuw7jW9HdyMWl
 AQVaV0jP88/uvX5Tg6u94/ysUv2dT8DU4FdQ3mLt20N7BuV7j0xGskllfHtUSuU7z3wdYFF0e/W
 taTSbCtfkGL8xtcNkCtGDpeebOZVoNLNmZhYjA8bPA+F7Nopnv1LfZN06l/shZ5ssHJwAMMDXy4
 aPqXEmJkE4lE5bOFGBQ==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2ccbb7 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=qDYLbBkia_Ydw4uMt0QA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX8JnkClvmJZne
 bq0bGolrr3zrBBzvGcfTfjrJWylKdPVcuBq3bTRNT4JLMcxw7xTdCZ1QqpmTyx1Uz207hIJvbLQ
 fR6ZoUyfj8UcfE/A8RGmwTQV1QSmFEI=
X-Proofpoint-GUID: ttCdbLR-WL2bMOc6WlMFUDprPxp5Mzl_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240029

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
Changes in v2:
- Fix dt-binding: remove Linux driver references from description
- Fix dt-binding: correct firmware-name (NVM only, no qca/ prefix, max-speed 3000000)

Link to v1: https://patch.msgid.link/20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com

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
      dt-bindings: bluetooth: add qcom,qca6595-bt
      Bluetooth: qca: add QCA6595 support

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 14 +++++++-
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 21 ++++++++++-
 4 files changed, 75 insertions(+), 2 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
--  
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

