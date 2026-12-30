Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623846;
	b=woHlo3KPIJJ0RyDHlLf5m/rMLxIG4DkQUaYRZ1nVj7tdpJyxJEmOIVxeUdjlBYifRsW1
	 1VDJjPrW41rbNf25E5lW+XxLsJ5uF4UNXUpQPBF9My+OlSFLbVNkynDo6sF8r3nV+65GM
	 Nlkt1Kuw/b3itHgkbzEcdXmO5YzzRMkFzo+/H4Vw/JntxCaLQdM4/tJeJg+M9eGWscCP4
	 4Qdqlc9wf5acsj0RvvDwujW2By18VM40FIHI9Q0NBoHa8loqiMxRsuxslSXtrnKeFm+9g
	 urnh2Rdclp0Wq2wsFdlUXRxNwViKdl6oOmS0H7noJHKOkeaDzBa4G53sJ3/+tM79O6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623846;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YQvBZtx5YwnKuDglzr+Mts8xi7fuX5Bo6LHu0sJvu9A=;
	b=qtQIRN0J2q2vgPiWdgJpWhVrzjyihas4XQpPOnLKm4tEYTXCnwPYpBCbSD2tvmPYpeHw
	 vR2PSzFuWTns7Zq6WKHZAIsO9AlN7mS71w6Bb3TRtrzlKZFEFj0t2hiBiLjZoBG5PTyvb
	 uE6Q2/hUWd6ffr1BMsn4WqXa0Wqq1ZKAHdQmL3tYgnrX6OMlsf4ZER9e2k7nHmWlN1uwU
	 2cZNYfTISjr+udrK+VP4EtmsgUHsxjQCn/6e/I58UoiaasJ34YmKx6iL38HPs8SA+XJRu
	 IrkXTmoI4x+REpBMdFIaPE/0Py/NHBVsftlYN5AbxvSVoqyiFr1RCGaYzPadw0NpW1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79736606A696;
	Wed, 30 Dec 2026 09:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79736606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.98.11.201) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 01:44:03 -0800
From: Ye He <ye.he@amlogic.com>
Date: Wed, 30 Dec 2026 17:43:55 +0800
Subject: [PATCH 3/5] Bluetooth: hci_aml: reset controller before power on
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
Message-ID: <20261230-bt-aml-w165s1-full-v1-3-1d9da20034c4@amlogic.com>
References: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
In-Reply-To: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	<luiz.dentz@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
CC: <linux-bluetooth@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, Ye He <ye.he@amlogic.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798623836; l=1159;
 i=ye.he@amlogic.com; s=20250225; h=from:subject:message-id;
 bh=yw6QurIxXCKtI0Lu5zbvD5gC7SL7w0m5nJcJZsIU5Yk=;
 b=DcdgZHGTdhuq4Bsz/+llIpkft0ENwIJFNWAfz2Dx8Cl/tax6unDY9btu8uPOJrIK/eu9MkMOX
 +kCNLx1jmWKBWC28FM5lhAjUTrDhPMfiH0Og0nN0opGjbH46RxsToWQ
X-Developer-Key: i=ye.he@amlogic.com; a=ed25519;
 pk=hiK/p0mkXYSkX8Ooa496DfgjnbtdcyXSPFwK2LN49CE=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Pull BT_EN low for 20ms before asserting it, so the controller starts
from a clean reset state even when it was left enabled previously,
e.g. by a warm reboot.

Signed-off-by: Ye He <ye.he@amlogic.com>
---
 drivers/bluetooth/hci_aml.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/hci_aml.c b/drivers/bluetooth/hci_aml.c
index f5b31cbd9c4db54b6cfb3544569b5cf75af982bd..81c07bae2c122cf3a53315022237413f0169325a 100644
--- a/drivers/bluetooth/hci_aml.c
+++ b/drivers/bluetooth/hci_aml.c
@@ -664,10 +664,17 @@ static int aml_power_on(struct aml_serdev *amldev)
 		return err;
 	}
 
-	gpiod_set_value_cansleep(amldev->bt_en_gpio, 1);
+	/*
+	 * Pull BT_EN low before powering on to ensure the controller starts
+	 * from a clean reset state, in case it was left enabled previously.
+	 */
+	gpiod_set_value_cansleep(amldev->bt_en_gpio, 0);
+	msleep(20);
 
-	/* Wait 20ms for bluetooth controller power on */
+	/* Enable the bluetooth controller and wait 20ms for it to power on */
+	gpiod_set_value_cansleep(amldev->bt_en_gpio, 1);
 	msleep(20);
+
 	return 0;
 }
 

-- 
2.42.0

