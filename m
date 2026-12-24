Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104483;
	b=ns5D/BhGUkNMXSzF/pFXZDLjfiemPhe/Tkra3SnIIAUP/Vjsn15H984iUxhCSjfoLP1e
	 CqZwF0Y9ER2bh2eCIm11T0qMvfUczYaRHu/PE1DuCTpOuwStrFYe1cW1S1WMmDMXHje3Q
	 l/C4u2N3VZxL7b8ZxEFdm6VrFny138yIzaSJR6pec07ePkFSe8oHLtzJwNB5NguJrb3l9
	 8LUVPgCRpmO+rqSh8PPkk4zZl2a6M8/7bQFeZKj6uGeV7YYz5pHfZl9+e+tOJXmJFraDv
	 tAblGGC3QxrIkg8vbWE6hZqbFBziXyH08zdWXNqdIy+xOuLqLxpp9nZC0djfzLOD4EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QZVLb/NO0JzLT6wza8ZOKNmtCUMK6qXIgM6ELP556gY=;
	b=GeV//XZoUIty6Lq5NYLPXOE4NS56cGwPFKwpDFp1Qge843ifzQz5XWIWiNe1mFN9tbpu
	 4ZvAvtEzTztZaRdWLu3ROlWYTqb5bPnjFiwt8XXdq+trbW6/whn7IdCAt1UZRARb7Oc2F
	 xkwqa5KFKY5wQNdBQRacvwBwPJvxyOGKXlsE0C2l3Ir+DKnKoYiUMsBo+//GZ1N5LmBzx
	 n74AofrisoeknagefhhtUCbIfSbpECrD0uh9CdDW4kIkC0ntRHnx1Sw9x2elZnVht9GwS
	 5apCjdjk+RYlfSBlfAwMeGBX6MfQ1WreqXCzqBeGY5IcVCvBbIjk22atZGVRKHGWBhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rel8bY62;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImKLiGc6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC89606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 09:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rel8bY62;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImKLiGc6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93KFL4139701
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 09:28:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QZVLb/NO0JzLT6wza8ZOKN
	mtCUMK6qXIgM6ELP556gY=; b=Rel8bY6264w4XtzwcIInLOCKni8OYd6ToYseNN
	PrZglct5M5+fJqgb4c/MKkOkz5eIr0H0ryGdKIHY5mtW+Zcv74Dm57FInYmYS49/
	d3qIFxeJuZzWua66Aq1Ncq7gC34rMQ6mPh28YovUothYns9HeH9hEFa2NxigNxyB
	S8Zb6Kdl2Q5AJb72WS0OeCotIbH5dgKurKXXfa5Qzkw1SScL1yQEYtxiM+I2KHy9
	35ZIAv8Z5g3Q2a0+pf1hkDHPp5t0FCXR1uj6abQh69W2ze2UzxB5oMQE9Ld0tWaH
	305n7o809de4fKJ1l6u/2TMtPMu898EOpcOew1zmoCVeMpZw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcem4g2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 09:28:01 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3557813eec.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798104481; x=1798709281; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QZVLb/NO0JzLT6wza8ZOKNmtCUMK6qXIgM6ELP556gY=;
        b=ImKLiGc6P7A5hiZ2tOYV/Uka6hwr6YEYMaOEDZ1KHs12cM1uET7G2HjJcH0hVymrzr
         Z1nvLcMybOzvyD8Fo4hZXZRh95bB3jbnjcPhjlRBXHNVk7/IEtKRHv+r6tDyACvbYF2p
         juvu+owt/OnzIGCQZIGRZ3raHf1Wf6S2sti+7NvmRvv8yxc74Hctp9iBRn/pT3/BNptl
         CrwsUFdTCoIkNsdD9QZOPjbxVO1ujnJyzbUzpo1QO6gOxmKJQCQ4kb5IQQqwPuSATnmT
         ekPTwele6HZyXlBFJlcsbMGi064RZToNLPBcT0xxFElFCJdX/ilIn1ySjxUP6xmiR+A+
         tEog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104481; x=1798709281;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QZVLb/NO0JzLT6wza8ZOKNmtCUMK6qXIgM6ELP556gY=;
        b=ZrCinZoUKqmxCpRv+YUb7AfVzbpDmpKvOQKIh+vKmPqHoQ1/H4rXsqgznBI2JTIkNh
         HHM1y7tUeUIO0scZDVqjfPhkMb+eECZLb/XMZYgb45Qb5Vtn7l2A5WfF+T58SzV4ZnLy
         WXr/ajQg3RNtgxW34CLU1mJx3vE/3IG5K4Jvp4oZ+6YP+IbtT9/wLahZDcnwYfeUiAav
         W0EFq5ZjadTETDUF5T2XSUmXm+SsKlWcraggJXo66mkgQWVg/bUFXA8FrGTiHAK+McJt
         5fqLP+Bts2ii5HV7wHDg7Y41txwL9kuAL4JGPudddfc+z3mZGAB5HGQFhY+p4VIxVUzQ
         5GPw==
X-Forwarded-Encrypted: i=1; AL+hErFdSq3E1kitE0NPrDdx6EmialOBdYh9l6cFkFO11Axszfkuhba0l4C6RgtoHjEL7PU5X/lVKbUo4WSVChj2+gQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGjmQqjakq0Y1M3GxwBn4jGyv1HZJe2isz/4kjtijhkU0vfRKn
	SnambRWm5l9E3HS5h//YGCAV3qCAmPMmDt1/IY4+S9oHqhbc5NTAILzFBWTQXJqQtVpo8CnodPU
	oEtZCiZ+B9SsJ5/XdmZSW/+4T9GKhkCpEFt08bXNyNXvLl72YAB8GjXlokmyZMd73rm+PUDU=
X-Gm-Gg: AZFdTZeSaJd5nYSEBBeoqcwv0ySkRk2x2Vw9r7dU1k2awvE/qP3Ld/Gg1xX0R2ISyxU
	6uVYHOEWRXA6oLAQbyiMtEhvZLaQr20294Su2Q976Fci/hd5H5o73ThYEbhDq/TgCGz5hoH91BO
	J9tn26xB4jO1H1Awv5St1WaKWHwfDOcOERViTDd+6x2PDhF5SsIfMBLLPuoo2Cbt8WtioHkcNAb
	/9PjNK4CMEdVmG0MheDWHXylcg+OahOKfSyW42P2h8/w2PTsy/Pyce5QZrH+70cb7akWMBttSDQ
	h6fLbZINKoAFdIRI7FGMYx0Ncie259ZkpwNOlGbN6XZLUOZ0WM6ENjHvL4v4HsPox9e6UCIxx8L
	2aQOcQ15VKrCqgp2kZ7U5F84RxOytcuKXbi3HZQ8VxiIuW9Cd4gR/IVv9CSMmxbHp1/DAG7m+jV
	calzpGnSxLYZe84JA=
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr11264923eec.0.1798104480772;
        Thu, 24 Dec 2026 01:28:00 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr11264894eec.0.1798104480175;
        Thu, 24 Dec 2026 01:28:00 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm48560109eec.21.2026.12.24.01.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:27:59 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v4 0/2] Add QCA6595 Bluetooth support
Date: Thu, 24 Dec 2026 17:27:53 +0800
Message-Id: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJnlLGsC/4XNTQ6CMBAF4KuYri3pDAXElfcwLsowaI1SbIFoD
 He34NafzSQvefO9pwjsLQexXT2F59EG69oY9Hol6GTaI0tbxyxQYQ6IWt7I5FmZyaqXYeg653u
 J0BgC0FmtjIiPnefG3hd0f3jnMFRnpn6W5sbJht75x7I6wtz7OTCCVNKolOuSlaIm37kQkttgL
 uSu1yQeMe+M+F/CKBWEAAVVJi+yL1L6X0qjpMtNqiuEmpk+SNM0vQDtjqdbYQEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104476; l=2500;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=NXSM9bF48BA91wAB7Vf0gfbwURX6XIiYKVlS5Lcbc2w=;
 b=PNan2Pa1GknRsZs0djqVWTJMtffkCaDu0Y6By02mpqiBBKaOH/umxZgs3NIs0GAQcvqvYwxIE
 Lx2N8EdMoX9CfjcsfyO42sSgLpamtNvgFZd9X52RW5esfyBMbZu1IK/
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2ce5a1 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: 1M7DmUfQlE5HKnK89nDzdOVnuSW4wD3m
X-Proofpoint-GUID: 1M7DmUfQlE5HKnK89nDzdOVnuSW4wD3m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfX7q0WLZnQ7day
 7MXACnUYw7n0CcW/mGDo16oXfBwpyRDUdu0pLU/XxEWHCKtFA8d3TBlBVA/4cl2fgAx4Yey8r+r
 wA+FHauwJhM0wRi7Wu4i+1oLl15pSjg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfX0u/I51so9gee
 UmLIITOnGVqoKwywxH+UmrkvNi9bo8T0JKQGPkWxBdfXOKNMjLIhnsIBZM6x9lZGE3i+n5IW4YS
 q1plY4R/3Ub5xcXpC5hG0ExsdRNqmIuBXzNMze1PIGTAKIryowfymDc0JLq1jZTkmDmHJcdJfPw
 LdWlFuQZ1MibddmC92mIyzrI1tgLZKqn66UoXGAnyFEm54pFwcjPR5A/BEvsHi5lkTvol5MXCnv
 K5WuV8KB1QpTyCyhj1h/lxRx8+LKYRCluHmRB3quT05PoyST2QLGRMYDIoI6lE1LWtgaCXuDbub
 j+G+2OE+ysd6MW5vH8XC6kBucKoS1qOTD5lbbyaP157KzF1EqENvLnQkwxn3z6JDSMyjzYNk82l
 Pb3EJa4bloOTctS/jJGRTU/HGY/KPZAhnYdyuNR0ots4OCs6HsQ+GdQS3gQevOCQE9k+7XRBVWh
 PAkrmwEq5TApGHSm8wQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240037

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
      dt-bindings: bluetooth: add qcom,qca6595-bt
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

