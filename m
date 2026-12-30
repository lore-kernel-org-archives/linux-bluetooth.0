Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623839;
	b=2NfgfueMMBfATo1npM22LzltXCJ7ImnaAJ16lZdjEv5jSMQTpOC7t1TCVS+fOlW/mUlE
	 YOfyO86Gx9c35ysphNE3qRdaZ9SCwL30LT4ZM+CLxCHMcnzhZV3iJm+HXb3q/2VUsoFwQ
	 YwPiaPbwrGkxTbGy59b09KB5s/+It3dJmeC++3aK5qgzfE5zSJqU3EMYTfJa00EtNgbZw
	 AqIH717aGZKmuugCjVbUs7nU5efXSgnf7BcScSq6M2wJq7ZhSrjlB+lfV55xpjaCSlnwH
	 E06RbSiUi5Iat7xhFwQI6QlkYnVpsGOczjoDerCaWyrvJRxtqmBDz7gYeCdp/cNahWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623839;
	h=DMARC-Filter:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=73yjegrIcrdU1RYa51x4eEgl0N1Rv2L9qVsu8RfJS9Q=;
	b=bSZwluiYb4Ns06koEdN8hEbTAZX/Up8o1PenV21NjbTQtu0zrxQ+4pvOGkktleNSWCE5
	 2Yw0A0/rIMJmcczI8L+3g5QnJLycyGLMM1YCHUho8mr4NItTePMDbAlgjeqqPmXFiZvYO
	 igNIpmr2wTC5s8yKG2BYI5tsNAifDFB/ybTVjEhGDrqMABa4eiNWhLdm80CqOvkOSZGx3
	 0yUSRfbQJ3eW7U9EpXxiikTnIPoDS7FUkvcL30Trqnq7XLzeVSiWVIdSr5WJ20heDGlbl
	 1mHj+Z/Ohoa/7rGU7O3HFboEMUXHWqCD+XS/mzt6OXaQxgCGfhXtvPYb9l5mpHIpXOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C59606A31F;
	Wed, 30 Dec 2026 09:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.98.11.201) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 01:43:56 -0800
From: Ye He <ye.he@amlogic.com>
Subject: [PATCH 0/5] Bluetooth: hci_aml: add support for Amlogic W165S1
Date: Wed, 30 Dec 2026 17:43:52 +0800
Message-ID: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAFjSNGsC/x3MSQqAMAxA0atI1gY6aEGvIi6qphqoA60TiHe3u
 HyL/x+IFJgi1NkDgU6OvC4JMs+gn+wyEvKQDEooI5UW2O1oZ4+XNGWU6A7vsaiGwhhNJSkNKdw
 COb7/adO+7weMW0qTZAAAAA==
X-Change-ID: 20261230-bt-aml-w165s1-full-49d4663e5e23
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	<luiz.dentz@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
CC: <linux-bluetooth@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, Ye He <ye.he@amlogic.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798623836; l=1938;
 i=ye.he@amlogic.com; s=20250225; h=from:subject:message-id;
 bh=6Byj3IT00PiWEULi5tNQMI79L+IhkAihSewbuOFYA0g=;
 b=+if+tQ1f1Xp6mkTKAeEKB5aCDlp+mt5uge6jluXzclrN0S1bewhNVM0qG/fD23xTknIonOwZH
 M2rqFzFBORMDE9S6Q7kMeUc5CVdBjUWZ+zJv+3PMHRhWX5JGlFnFCq+
X-Developer-Key: i=ye.he@amlogic.com; a=ed25519;
 pk=hiK/p0mkXYSkX8Ooa496DfgjnbtdcyXSPFwK2LN49CE=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Add support for the Amlogic W165S1 Bluetooth controller.

The series is organized as a progression:

Patch 1: move the hardcoded TCI register addresses and operation
         parameters into per-device data (struct aml_tci_data),
         no functional change.

Patch 2: refactor the firmware download path, splitting firmware
         parsing into legacy and extended format helpers and
         preparing for the extended image layout (16-byte header
         with an additional ADD segment).

Patch 3: pull BT_EN low before powering on so the controller starts
         from a clean reset state, e.g. after a warm reboot.

Patch 4: add the w165s1-bt compatible to the Amlogic Bluetooth
         DT bindings.

Patch 5: add the W165S1 device data and DT compatible to the
         hci_aml driver.

This series supersedes the previously posted
"[PATCH v3 0/2] Bluetooth: hci_aml: prepare for Amlogic W165S1
support":
https://lore.kernel.org/r/20261230-bt-aml-hci-aml-refactor-v3-0-34f2cd41c7d4@amlogic.com
Patches 1-3 are unchanged; the series has been consolidated with the
W165S1 support patches for easier review.

No functional change is intended for existing chips (w155s2, w265s2).

---
Ye He (5):
      Bluetooth: hci_aml: move TCI operation parameters into device data
      Bluetooth: hci_aml: split firmware parsing into legacy and extended helpers
      Bluetooth: hci_aml: reset controller before power on
      dt-bindings: net: bluetooth: Add Amlogic w165s1-bt binding
      Bluetooth: hci_aml: add support for Amlogic W165S1

 .../bindings/net/bluetooth/amlogic,w155s2-bt.yaml  |   1 +
 drivers/bluetooth/hci_aml.c                        | 353 ++++++++++++++++-----
 2 files changed, 283 insertions(+), 71 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261230-bt-aml-w165s1-full-49d4663e5e23

Best regards,
-- 
Ye He <ye.he@amlogic.com>

