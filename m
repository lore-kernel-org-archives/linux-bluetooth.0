Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623849;
	b=A8FZ2s2d5/rl47ts19vx9pTEVvn85nOv49FxI6SazLfUrv4b3QO0H05li5cj9+PBuzf9
	 POgONedEXCM3ELTC97Bo0//UH3R9I2usB8rXgEhJcTdQwKwSsqfhcnR8kzWR6drLSOnu8
	 jdZEg/kdA68SgRGLcQbINuOjF6xAKRrmxGG+g8KV1LdtL1ig1UWwugw5/vAx3wwhzP97D
	 b/gGHMqYmtL+H44Igwj102KTzv/QsAvukA3KEozMuXquEXg9DYYx6w1zQKQKZXJB8RHEl
	 eONesBMTtsNhG/eom9V2iL0Y2iwFLyqV3eovBqMMV+FdiB+Y2yaaAcr2U2iTX6z8qng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623849;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=kKLpbt6T0auj42+BMVK1P2aShBum0LvFMV9Fh/XY0vg=;
	b=hkvib7vE5Ud/AFN4s8o8xsHCD6mCXyJRkXaY5qfmDDbXz8vhguQ+i4+7sfzj1ohIaqyg
	 8DEuwtl7HimTuavNuxqXPlYw0QTTAcEFG558za97Rm39/zZdkElb6i53JNpMaOkTkeKwc
	 V8/h0hU1BeQPa10+TqfxSeFlbUPMwL50rVNarYWP3w03xHYDiWgvepCUmPo/DerM4OCxn
	 T7gjbtboq5UzBpCVU9XXfD2yNztuxaZF9j7w7wEZApE0gcwBo7BLs1rYYwUY+501IMt1O
	 /pcgRLvLZSHAharqSfr+NBjFfljicqThEg78Ltv4XFDGqW9lSuhjU5SJM0ykd6L//Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8DF606A6A6;
	Wed, 30 Dec 2026 09:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C8DF606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.98.11.201) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 01:44:06 -0800
From: Ye He <ye.he@amlogic.com>
Date: Wed, 30 Dec 2026 17:43:56 +0800
Subject: [PATCH 4/5] dt-bindings: net: bluetooth: Add Amlogic w165s1-bt
 binding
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
Message-ID: <20261230-bt-aml-w165s1-full-v1-4-1d9da20034c4@amlogic.com>
References: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
In-Reply-To: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	<luiz.dentz@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
CC: <linux-bluetooth@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, Ye He <ye.he@amlogic.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798623836; l=878;
 i=ye.he@amlogic.com; s=20250225; h=from:subject:message-id;
 bh=MQHxbgNxwhE0Aa7ycs2kaz3uJK/CvqIwdK8hAhaZh0c=;
 b=zkGeIdRp1cUrA7dZCAV/guHnp621glTMlvLhL4UwWXIO+U6IgEb9d9mHMvrI0OquyNst3zqld
 c22w7q9uvqgCEiwdT6ejQJyFVsIZLS9QdEtWfVdL2u/vR9cj/ITTy2f
X-Developer-Key: i=ye.he@amlogic.com; a=ed25519;
 pk=hiK/p0mkXYSkX8Ooa496DfgjnbtdcyXSPFwK2LN49CE=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Add the Bluetooth device binding for the Amlogic w165s1-bt
wireless chip under the Amlogic Bluetooth bindings.

Signed-off-by: Ye He <ye.he@amlogic.com>
---
 Documentation/devicetree/bindings/net/bluetooth/amlogic,w155s2-bt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/amlogic,w155s2-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/amlogic,w155s2-bt.yaml
index 6fd7557039d22eb3dbd2efd3b5ca5c59aef55d32..39f5f09adc2061f24a22d51e7a45b490d38a5445 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/amlogic,w155s2-bt.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/amlogic,w155s2-bt.yaml
@@ -26,6 +26,7 @@ properties:
       - enum:
           - amlogic,w155s2-bt
           - amlogic,w265s2-bt
+          - amlogic,w165s1-bt
 
   clocks:
     maxItems: 1

-- 
2.42.0

