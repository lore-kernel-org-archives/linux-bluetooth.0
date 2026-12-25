Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211789;
	b=ZtwuiKhw0k2bIj3fJ/N0U66HOrenhm+abtqIjouZX24rIJuqtunA5Z26xciywTHT4+Id
	 gT9oNBBDNW44lLycmtwSIpK6YFzic/rylOXt/9RWuIZUj9I7Zd3CSpnB3TUwloUAURvLL
	 diHuR5Eejjd3QPAp4PiLrRsFUXvhmrV3NrLR+An5Y/0uX5ifwG7DLyaSsuA5Dih8QJkl7
	 wyubqwUha4969J+mjGObV3VclUngYEKcl2WRdo8Lbb8YsnSbTXifPLj0dw3eqjwOH7Pah
	 D8Wu+/kmIA6ELgtkwOXkrgDjXiWgVVsKODt0GQ00/QMu5atZvdQD3YRL7wjiP5EycXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
	b=e7txmqpciYYpBedCS4i/w5OOw/KYIGNkMAC0PGKkh6G/HK4yrbFJtVlvrp2X4fmaeDCf
	 twb0VcTXsaa5+2gRapO79h+oEhKNOgTyBJQP3Xp6f0iqVomwFALgxH4Maya9itL2Z/de0
	 opxSczBSISjM2thMtkyomWC1sN/d9SpajhVfawuxzV9B4ff6ytcFvwa9w2swD5iygRByO
	 +691fi3Dh7dDdonJe4F6FZtDjjd8lyvMTXFH/cgUILCE+QfIH3Yw0+5KbyhyWnUx2okZV
	 NQEThm7xyPDKJ2Rp5x9MyPSZ0qoWdNpH77ptigdN5WM5w844oa6gK30RIoeHBHtRZuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlvbWBkt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiQ4kbmo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB25606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlvbWBkt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiQ4kbmo
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCB1aL3420898
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CG488t+JTkYB3bdlPLWTBT
	8MeXuS1EKXATZ5K1RIJLE=; b=UlvbWBktDespyqBbtOuFjz85GKi8odH8zZaCV0
	cjRD5ZVPQ0oChC7mVosAddKk6Oox4231qvrnftQcRC3oygeUPfL+TAKHGGdK7mwT
	D6hPZ/2VraQGiqt7FXU+2tJJ64q7l0GE+59MO3epURF/aniSrCkVSXm1iNmmoTYe
	5UUmJdekol5mC+xMUari/7b3Yhm6mNRHK/1yV2kLMr9FntHQ/h9v9AfEy6WFd8Ik
	Iv4Fnv+DAqwa3Jsx/aqd8s+wPndyRZWhdTqbcvlhNuFwrHayWKtj08dxozZkvSDV
	9zt3ZTKqypIaxhQtz/pyNBZ7uQ//vIhVPlJC3XTMcGLQ27mg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46ryrj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:28 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa164ef9bso4443688eec.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 07:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211788; x=1798816588; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
        b=kiQ4kbmoz95/GfL+lpHThrfEWWWZ+k63s/qa+qlMeVvi6qSF7aIQFAERZtXpaoV8X9
         z3+5Gyn4zL/AbATZ0YP48NyJipju00y2dwynSGBkD2Kc2hOSMvBWYcYIQX3XsSl41z3O
         IEsrfkwuvOhk6iF6VqG8/izz0GinK61FI92C8xQROVb7om3OUqL8chOxuR+w3auHdsWG
         dzFX5q4CR/Z/mfrt9CWBfcZaqgSxbRFH4Wr5SfRJYkEY67dyEx/ZVC9h6INWL7Z9SMBb
         /hsyC3TDkWiFx9vZrAs2qCYhZdbZAoblTNzk3AbralhfukpIXPBiozV1BhEwE2pA7wCP
         NPzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211788; x=1798816588;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
        b=BPHU9qmCbNm1gucBMfgyFXG+Z53+InrRL45KdnvVuSgvc0WHqD1kP63LKTKL7UTET4
         HrdbptiJvT7Nsj3ZBpCVmBAFBN6WN73zuoipiSAqBWay0vxXk7Ds1Q0uEWYMx1XnGF3S
         numLf4A1exEgUDqwqLBk7+oeg8lu5hnnk0xjfIhAOePdMh95IF5DyU5Gj9RP9xDIhTC6
         7L6hnd3Uyj9ZVszT7g1NidGVZwgpOkTOWgF54zNb3wGM1Hw+Jks+iW5VNoZ5j9qzOQk3
         tzbIEW/meur94eBmGYqkdW2p4PML+E//jGkVroXWLSAeU5e1ppUgDwZwECbuJUTQFv4m
         I9LA==
X-Forwarded-Encrypted: i=1; AL+hErHs+5DWxF/xYhaNqgoESOBp/4zZijyT072+W/IFryOE+WzqXqPioArUMwiLCYAq5eWxQh0qsPphJSB/m+p9xzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBwQ4qS/RPTwPcjcZt36X+RjWooC0D9gey46ngtzwsyhbXAqqj
	hI6IBV2CN52Tw6VR/Vm9/SYr3RX7I1575yimpaLihR/BcrYC7V/Ffs5u1HVINCgAg6r9aEbzSsT
	mlT5BSu0XUk/qOXY+YBOpR2JTQIzVsAmWSi3uSzJR/umICKOagB9N/jtTjJAwjaA8FMWTwhG/gi
	H7Q6rVog==
X-Gm-Gg: AZFdTZdGoS1Nmp15zDoefc4bZEvjyDGuinzUwmR7Kbb+6u+nixeAJFbSafDfoemp0D+
	qb7BFZZAiQ9jerS4dsLOJTaADKJFevIxDFCBQ6FH6aisiu9Pn3v7hrHvTryFTAAoRjb7pK1h0ka
	aCgEo/+6fiASIO07kcLpLQUzR5kmN/0q1KOBhODNeyaK7xQ4lvt27uM5oOhkQ5+I0igbN2GAMjk
	b5bkulzhI9XqE26+Lz3xJEsOP2HLfkWNPwRl4PwCwtET8DBPdoJ0h4xvGT6HEIV6wi3coLVb+pE
	KXyuw8764nKgPosdOMpZ+SicFjAicQmx2V2dwgqgY5OIzvmqqoep5pxT4fP2HoRbJ6tMHKA5WnF
	DfvAaaVRx1Qn6zN2RSNEMBaTr62gopDc8+8f/QFnBAguZcdLaseFeJFv5LLLlH3z5XegY8PLU7W
	ItrOUaWbwPv9hg5xM=
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr18304709eec.32.1798211787625;
        Fri, 25 Dec 2026 07:16:27 -0800 (PST)
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr18304684eec.32.1798211787116;
        Fri, 25 Dec 2026 07:16:27 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm28674378eec.29.2026.12.25.07.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:16:26 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v6 0/2] Add QCA6595 Bluetooth support
Date: Fri, 25 Dec 2026 23:16:19 +0800
Message-Id: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMOILmsC/4XPy07DMBAF0F+pvMaVZ/xIwor/QCz8mFAjWqd2E
 oGq/DtO2bBoyGakK82cq7mxQjlSYc+HG8s0xxLTpQbzdGD+ZC/vxGOomaFAA4iKX701utPcjbx
 Mw5DyyBF66wGUDsKyejhk6uPXHX19+81lch/kx1VaN06xjCl/31tnWPf+LZiBC26FpNCREL43L
 6mU43Wynz6dz8c62Noz476EVWo8AjTeWdPoDUnuS7JKqmulcgiByG9Ial9S63etpNYYFLIJG5L
 +K+mHkq4SKdNr1ToRDDyQlmX5AaOZmM71AQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798211783; l=2958;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=FxXA28/zDiP8fXXvluPjA0lhbSqdHvh5I+IEDuYkOgA=;
 b=QU+KbqIRufDQmNeY4DEgfPeghJamK4WqEeY+mcVFyzgv9621TghKOH9cn9Hd2h+TKknvaaZWU
 NBU0tzBlTe9D4a+04Jx6qCeALwx5b/AHISYURNFE2fs6CHRCfZfZB/u
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfXyXcwvpMJWGFj
 cJJoUlP0zUYIDqQInr9MO0Fncs0Han4JkGCJq+MdzFFZxK8N9uXnmKvgBREK70Bm63DRBGTGDuz
 wC0tN2rQNsPObAWnwyvbvWrQ/vHM+yg=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e88cc cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: gzvtnP9W4uZMCR2uNkTMOb1yu-Iw6UqZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfXzn9JxxF1HYWq
 GDESSzAiRj3ZAbW8bwKZmX2bakrG0KilCX9Wt+C8yxrX1E3arHkavodYamCIDlK/iIuA8gAd/gC
 Z1+swdd9XaDEhd+Lxuk68P8RQtXijemnDl4NWWJMlTnWY7Q+PGeLN1C+cAQrIZ8RzA0xrWFPNpV
 1bzODJyqb86aBOhj31q7THEmiy5wk8/we8vPyo8MoEycsP7Pf1Pae9QyRjJkxhObggkXD5qN0Vf
 0wXZZgSehobzA1PANingrAmdO3qcL41SQvoLTJ0iglM44vpwLkPBNF4DiJ9FAJwbLsAnZXxYUhF
 2AZlZfXxRA9R8dlSA1bCk//g0xL6oEiirhIzjkveMn1fxafvNYX0frhwpyqGc6c0F4ocMcfpseH
 V3yG5TgfOizHa9dbkrknfI6QFKeXKEwnXdNUZvPbLZMsVn6C69/15Yun17knylazBU575wT+X16
 QqFuwZWL0ZUFYeNhx3w==
X-Proofpoint-ORIG-GUID: gzvtnP9W4uZMCR2uNkTMOb1yu-Iw6UqZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250060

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
Changes in v6:
- dt-binding: add description clarifying no regulator or GPIO properties are needed
- btqca: add explicit QCA6595 no-op case in qca_disable_soc_logging()
- Link to v5: https://lore.kernel.org/r/20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com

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

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 15 ++++++++
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 23 +++++++++++-
 4 files changed, 79 insertions(+), 1 deletion(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
-- 
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

