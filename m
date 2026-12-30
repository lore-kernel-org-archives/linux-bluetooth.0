Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618216;
	b=bumh9I+H5YKOV0m6g0TNka3zs70rx7wYAC8WE9cgwzVXiLGlFxyrjQSWXFHLUSNga3jg
	 i/Gj0uy1KUb/sio4V7BHQXLJ9hRQr/m0j27O7QVPAOk1bZsybrq9MYNmc3Wwp47Q/+WGj
	 37/MiJ3d7/Wqrp/M0HbwRCqW4kbRFpt5ih0oU2ll8SBrFLJIJUgZMLAjnS28NpgGluhZu
	 KH85vRevfnFbsMZaw3KkMBO1LhJO9DC7SmpYBQYInwx+HKrzWgtimie4HCBqCu+eCpQFx
	 9sqNY2N1o3IwhsF69eRou+/Jjis0PCXaroQ3yP5s4+DAoVhQc9b0n7MgKh4tYfnUIzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618216;
	h=DMARC-Filter:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=mGOrvb4xdATJNCKPCCbs+4FIDBEBgamSxLyCYeau0GE=;
	b=XrM8gKrk/aLvAkdjMQ3C0Urybu1NSpidCc9pTUPVBaOUrKHMob+S6M3xktSHq2eNVW05
	 7WvrTNBgz+mgeaBna+KQuFx4dvFWlaM0lvIlZLtQgMlwKTLQLPivuuUrjqYdBElmwW3GU
	 VNqj/kGaRdRywlo4Gyyv4YM1E8QfetXrooT2DqQlYiWDNDc5wWgxzkVEHHhgT0owhuliw
	 WqHYGYVjXEwHB11XM0CzqAonWlxHta5otgGf2yPrewYtnexIcSazcBQ50JPl+wmBaO+3v
	 dwh9lgHEYq5rfpCZyX5EMCA2Wgdc5VOiF+nEGLzkwAwUvHOn8a4rm6GNjNX2J/3pVLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE87606A682;
	Wed, 30 Dec 2026 08:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE87606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.98.11.201) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 00:10:13 -0800
From: Ye He <ye.he@amlogic.com>
Subject: [PATCH 0/2] Bluetooth: hci_aml: prepare for Amlogic W165S1 support
Date: Wed, 30 Dec 2026 16:10:09 +0800
Message-ID: <20261230-bt-aml-hci-aml-refactor-v1-0-b62afd5e0833@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAGG8NGsC/x2MUQqAIBAFrxL73UJqBXWV6ENtq4WyUIlAvHvS1
 zAM7yUI5JkCjFUCTw8HvlwRUVdgd+02Ql6Kg2xkL6Rq0ETU54G75Z+eVm3j5VEKY1S/tMYOHZT
 1XQq///M05/wBze45J2kAAAA=
X-Change-ID: 20261230-bt-aml-hci-aml-refactor-21bb36d4bc95
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	<luiz.dentz@gmail.com>
CC: <linux-bluetooth@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Ye He
	<ye.he@amlogic.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798618212; l=1069;
 i=ye.he@amlogic.com; s=20250225; h=from:subject:message-id;
 bh=J6Yx7yc/o24svl6qux9uEiNCvSkpSIOPOgr+1foq3DU=;
 b=bAtRNJCB5ANTqcybAi8Q1rQKVbGWiShnfhJJC2sxhuQ7JhNsRzTPULgZf6SwvQQ8zR3T1Shwt
 AX7KC+TrW4zCvw2qHhUUXwfoSer5ZxeNRczzVTHO6nxMQgOLUOzUzQ/
X-Developer-Key: i=ye.he@amlogic.com; a=ed25519;
 pk=hiK/p0mkXYSkX8Ooa496DfgjnbtdcyXSPFwK2LN49CE=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Two cleanup patches preparing the hci_aml driver for the upcoming
Amlogic W165S1 Bluetooth controller support.

Patch 1: move the hardcoded TCI register addresses and operation
         parameters into per-device data (struct aml_tci_data),
         no functional change.

Patch 2: refactor the firmware download path, splitting firmware
         parsing into legacy and extended format helpers and
         preparing for the extended image layout (16-byte header
         with an additional ADD segment).

No functional change is intended for existing chips (w155s2, w265s2).

---
Ye He (2):
      Bluetooth: hci_aml: move TCI operation parameters into device data
      Bluetooth: hci_aml: split firmware parsing into legacy and extended helpers

 drivers/bluetooth/hci_aml.c | 318 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 249 insertions(+), 69 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261230-bt-aml-hci-aml-refactor-21bb36d4bc95

Best regards,
-- 
Ye He <ye.he@amlogic.com>

