Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797931790;
	b=hmpKLPFheOqcdvMKvKBb5zMu25c0DlZpI8Xr8pDJwxOsfsmVW+vx3jgQ7lP6H5QyGOer
	 ghdDD+uZI4LHYnjaJcNjB/1+eWgYkvJhQkeRweIiqyXcj1PexNsr579PYI5IO+inTcsJk
	 rqCunR8oIgYOrQ2OvbyGeHjBsIw9ncnR6h8Nv0dII2xjJE/DAvJpLrR1Yo77Ldk2NnH1J
	 PvqEonoEEl6NhXpwUZ5i9py3tww9ikqw0QRAfH6GFlcLCFE2QdW8MK0llZ/LjRS8Hyq6m
	 4JWrUcRxTaMIRGt0GKb4eV8B2zZN4PL8aBkCo825P69Vw2lzJQqe5bnYkuL6dg35HDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931790;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1Ac02T/tTqG/qwP5mXqZhMPV7+K6JJs4/C7x8m45x14=;
	b=qQltmFS3ySjY1lW5nzWgCsRJ2asteXrmXiz+iq87sSR70w9nZmRITVbQdVY4BFqOdVg9
	 nLQcGeMqhxPMKsE/Xw69YrpcTebfujvXZYz3o1MEnnjCTk74JVEM+V/SdPLX2JZHXeQEi
	 fMVjQkbgB+kDSG9D+Q/181RNC3Zfvt16oWOMGwpXdd2YxSWWhQvE8DhtkFG8mqxcgVpw/
	 JgCliDIlK5EHOmWfC9IOTkfb0aVGkJlCKJRhJJ8LlnItinWwGnt6byWkqWSevfusf9WhS
	 uU19BXMM0OafQNUko6S2H55VCuBlJYyA+rRD9SxIl+xDvWJ3Yn6uCXrI5ukjUwIQ4pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmU4Myxl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586ED606A333;
	Tue, 22 Dec 2026 09:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmU4Myxl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797931790;
	b=rivMhiBtSU2ss+OJFkOSZdrMsJDxmJC1/nBDvSu+S4N1r7U5mj84kQcXeCgCBny80JCb
	 IFVXz29acn+Tg7Kf+vBE32oi+a5UxAEMNzxV2+SK0mrUJygPOvRD0tB5r6kSVqSrx+YvD
	 LQ22YI+ZF4RO3gp/IvWlVPV4KCnhP8CDidTfyHNREA4xDX4QCRJ0fGzbqw2/Fb+B2KDsr
	 xm4Gw2jH+V98ueD/p8jGLeTNP9TA1nsrn6ITOQPlf8w2M4dIShl3sL+usC6IBpouqBxHB
	 Lfq2Zf0WFFKmJa6cJUjDYs3pUaWiPyV4VgCrzMhlUdxQcLAeIE9OiqIqWUxSO8TsUPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797931790;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1Ac02T/tTqG/qwP5mXqZhMPV7+K6JJs4/C7x8m45x14=;
	b=kvUGGvJU/U2xDXvOJtPK5+qfYIVRB9bcDCrjmDG5LyC/jx+/dDl+PBS/yPawNLnFnRRb
	 BGOOSOqr9aCxYnMSctd+IrxwEd4t9rwv+7WalOQtYxNwpdVD++VCEAHFSrjDh/1FmBpFl
	 pCgrbrc0Wdie2e2tmtsYXfPUfA3s163t9GXzz+udTYN8uTpg8yuxQPUUGUYrNSNtuz6wT
	 ZNA0QZEk2lrcbURpRVkdm9k8xagFFDExv+Jx8ZTaht8b0rPJEvHkdcuJi6UrRm6z1RDSB
	 9K5HBjWFmCXyG1fjKZLbPv9AD8yxT2IR31a/PtPzZfSFwqRC/nOkQIeNAfqyRd31ImQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 655EC1F000DA;
	Tue, 22 Dec 2026 09:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931789;
	bh=1Ac02T/tTqG/qwP5mXqZhMPV7+K6JJs4/C7x8m45x14=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kmU4MyxlcseyIlhHX4VIgVzqJc3uiBKHKbBXyXT5BCzONiQqxrouYThs8gRq/zOUK
	 W0gU5rbUHwZ+nYJBIeNSLtlFzZu07LdJzTdAveXsESalwx305YvQItzxnu0+cgm6Le
	 k5Lzu/2zM84r9UhN2jO8dm7hDO/L6I7yHFPtHysHn69PAr8kApP6CCtyZS9AUFKade
	 X748iLVxfSRfZrIRdyoFtzJoufJnq4McUK66pp15D5gbx2Xfij2rcs4NIpZtAbavNr
	 SidyqC1MfHy9tZNK7KDP8T67qKoyTsGLN1QC7t1nmeDSetknlPGj9FOedemiA3M6NL
	 4BXutDAJhmYNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E484D56701;
	Tue, 22 Dec 2026 09:29:48 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:29:43 +0000
Subject: [PATCH 1/2] dt-bindings: net: bluetooth: realtek: Add RTL8822ES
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
Message-Id: <20261222-rtl8822es-bt-v1-1-106cae069e73@gmail.com>
References: <20261222-rtl8822es-bt-v1-0-106cae069e73@gmail.com>
In-Reply-To: <20261222-rtl8822es-bt-v1-0-106cae069e73@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Vasily Khoruzhick <anarsoul@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Max Chou <max.chou@realtek.com>, 
 Hilda Wu <hildawu@realtek.com>, linux-bluetooth@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797931788; l=1965;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=HrPTxihDRDHvx/jth1GKZVZQgRTB0cPE3TkOPZ/KHmI=;
 b=/u0AEt5amLEt1bzAnwikv+VbZavUdYSrHYCBnaW8RxyeFe9xnFb3OhSKrTMsAokOBmnjFhsQa
 41Mk84CfqrlC0gXoMm8qirHAsPugjtEk4DfgmxzmDRA9o/cEdsJqp1t
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The RTL8822ES has an SDIO Wi-Fi function and a Bluetooth function on a
UART, like the RTL8822CS. Its Bluetooth part uses the same H5 transport
and setup sequence, and the driver identifies the chip variant at run
time. Document it with realtek,rtl8822cs-bt as the fallback, as for the
RTL8852BS.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../devicetree/bindings/net/bluetooth/realtek,bluetooth.yaml     | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/realtek,bluetooth.yaml b/Documentation/devicetree/bindings/net/bluetooth/realtek,bluetooth.yaml
index ffdf13b0561d..9a871c37f5ec 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/realtek,bluetooth.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/realtek,bluetooth.yaml
@@ -4,14 +4,15 @@
 $id: http://devicetree.org/schemas/net/bluetooth/realtek,bluetooth.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: RTL8723BS/RTL8723CS/RTL8821CS/RTL8822CS/RTL8852BS Bluetooth
+title: RTL8723BS/RTL8723CS/RTL8821CS/RTL8822CS/RTL8822ES/RTL8852BS Bluetooth
 
 maintainers:
   - Vasily Khoruzhick <anarsoul@gmail.com>
   - Alistair Francis <alistair@alistair23.me>
 
 description:
-  RTL8723BS/RTL8723CS/RTL8821CS/RTL8822CS/RTL8852BS is a WiFi + BT chip.
+  RTL8723BS/RTL8723CS/RTL8821CS/RTL8822CS/RTL8822ES/RTL8852BS is a WiFi + BT
+  chip.
   WiFi part is connected over SDIO, while BT is connected over serial. It
   speaks H5 protocol with few extra commands to upload firmware and change
   module speed.
@@ -29,7 +30,9 @@ properties:
               - realtek,rtl8821cs-bt
           - const: realtek,rtl8723bs-bt
       - items:
-          - const: realtek,rtl8852bs-bt
+          - enum:
+              - realtek,rtl8822es-bt
+              - realtek,rtl8852bs-bt
           - const: realtek,rtl8822cs-bt
 
   device-wake-gpios:

-- 
2.43.0


