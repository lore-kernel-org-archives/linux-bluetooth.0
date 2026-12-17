Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526358;
	b=MBYICpNN2MWDDNaVzxV7OYsmf6EGsA3/HqPri/+8gCSYsCFmruwlxYWRjuhz02zy50Cs
	 3OGQWbgYLeEFdvmnl5IE7ILGWIVPykL0j9odq92OQzr2xTzRocVlTDRM0qLunPXvMoIj4
	 KS9nHkIygXiFX9ZTa2B2zkKEJU0n+DWAb7jBaGy7LOOu01GM7+N4Wz7SCsM+4LKvT337b
	 MkrCCIWZvjEM2KVYiZc5jh7jldZHsQ368NbLxyy729vUl6uKIGGrB7mUy3EZGuVYo/IxY
	 c2vCeZjj0+C0+Rk/KHl/+b6PBIiCQRR2SayFmajYxqU+48YxUbU647oARSQ/UJkONSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PEgJlFWyecu6VRgOQXW0AQ+3hubcTKFQXn3JliSRXv8=;
	b=sVkCF7zxEBVQrw2rJgSy4+MD5uqYTBegPHuSm8LcwjvngAl8eWkw31F+NlQXqJdeCFkd
	 m5iI2nxKQX7rX88iOW9WANHT5x9pm73KaKpNlBkU7ben/uNPKslHwmxB96DrusyRp8o8P
	 TtDaLlVbMSKrvmK7nLuU8qKQiUiOqj/+fZzTp1A/GypM1CD/UdUEfMt6cRjG6YV96pE18
	 9yhTtG02tYh8sM/PdRyQZKYoaM+xtayWvW8SMDlO6CBsrApYptmQOxZ4imCjffyAz0aCK
	 aoCQHlofgBe66FD7riO5eWWkqDEoCyGw+9j/x9dQm4lKCi5jR1/tP1k59TEvx9SNwOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obTpj1JV;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D51606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D51606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obTpj1JV
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so11938eec.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526356; x=1798131156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEgJlFWyecu6VRgOQXW0AQ+3hubcTKFQXn3JliSRXv8=;
        b=obTpj1JVsmKLSeOw7XaRXJz/elyYlASFXKjqe7ylQFigM+TSZy3VtAvj6sY04eqg3E
         1Ap0zZtyk1fGTPS/YQ/k1KuAZ3k2gRwpx97/kslcJTqYAerlkSaQCKl2jHEWX8NpFBUE
         e+AsLKpa9ztPGQzBLHBTQJ8ALuNp646tt2q25a0iME4jsrkp87hJGc5WhRdxDFYAEB3Q
         Oy+0BJA3YZZY123iM991rL4ErjLfArUWTIGJuTVtpWaZ0E6bQ5gde8GLKUsUfhkFEgt4
         dERD+mCY0BYC8NYh3Cfy1fkr50GWyOn330wziRViNLVCb07TBWPcg3tDw4y01lP03iIn
         0W4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526356; x=1798131156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEgJlFWyecu6VRgOQXW0AQ+3hubcTKFQXn3JliSRXv8=;
        b=MYlEgrI0no7iXk0cr5Z6V70QVdJDWCsHomW/ugkk+vDO80ZUS1/ftLgqxusBlpWej2
         3VzdwJLewlKSpwH15goPFCLP9ubWuTAsncToyugXmXav5XRicmZrDvre/gAMVWLNjein
         33+AVy3ledtQKRBvOODQfhCbGLomqwhj+VV8mSQgCdnOxuBhvOPSijyfNF8TGUCzL+PR
         hqmQuEZhuVp3BugZShYGJ5b+7IiYo9qkBHwXtgiTOIUA7D8KxZu+1lCO8IIpCWCJYxY4
         1KudEZVxfTI0tWOjwbn6rUvfUu+6T9+ldyLJ86bqBNPpS7gUEuni8PbPFrKEZgGCLEei
         janQ==
X-Forwarded-Encrypted: i=1; AL+hErGpsx1m5tZfYuMR1ISyVzxGsr0QjMxpBbhaNd2PiQrObQpipkm4zBvhu/rP9ZfLUOw+VeZSOHXm3TadL61/x60=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh7WvC8SAp/jLP1+yKKNNHw52r6pls/OXw6AKPyEdoOlvJZbxT
	UGh+yBeFRfJaNjw1xHgHzujVpZlsb9A898NbjW2CZBLcMNiapQnA7myU
X-Gm-Gg: AZFdTZdwc9jOhAcCk5rIasXAXba2A4qsduRhetYSgpyyMQyXa/QbjI30i54VPfW2uYi
	fX30r0vyQcRvrBDfU4ycNmeV3XDt/6HX6vILgcVZj3sYbUMZTXwKb3lNkSuKptZ26nXjTKOBuiD
	jU8+FqHsrJcoAY0sP/ZIaDwpQNDXKn1YPV5FaJEdkoMMMsmKGvCSLQzsDazMRUZt1h3wOPYo8LG
	W5V48vZtodLnE20XKNLgl07uu83bRhsu0ET9k2Yw/fVlSS4Yf2R/HZ4aPYCGE3ESnJKrT94INql
	wzWU76Aida9/SO1VVHiD+DZqfC9mark5WVBonsDDcg4/WvlStFNFJEWQ5X6H7n+ZReA6ghaxQdj
	KZhEBqbntI4oSX1ZhDdWkMNBVv/mB7/ky/9tPrKgfiUBwKNTrltvP8me+dJ/1UpQiknLXcDQhyi
	QZ0gQNGPz/wPh4HkQ9eiqPLkwlwMSnc++2Kz71I3b6eixURG+Av2h5il4OGVf9kg9jZbJPhlbgo
	Equi+ZbwXh8EF4NuJ8heClakEKrx1XL+YqjL1I0672twgiPswmMgGX6DpkVAvuHm0Y0N9NuiIC/
	mtxaPfG6KqHf1Bv9yb4BGA7Qg5wn8Fnq3aew4Y1J7gigy0YXgLIognPoOG1p2Zs8XlL3W4EnLPJ
	d4WoyA2E0ni5DRQVOdUr0
X-Received: by 2002:a05:7300:7b92:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a725d9be0mr3159413eec.17.1797526356499;
        Thu, 17 Dec 2026 08:52:36 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm22408543eec.10.2026.12.17.08.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:35 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	linux-bluetooth@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2] dt-bindings: bluetooth: brcm: Add BCM43752
Date: Thu, 17 Dec 2026 16:51:57 +0000
Message-ID: <20261217165157.2284544-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the Bluetooth part of the BCM43752, as found in the AP6275S
module. It needs no driver data of its own, so allow it with
brcm,bcm4329-bt as the fallback, like infineon,cyw43439-bt.

This takes over an earlier posting that added the compatible to the
driver and the binding: the review asked for a binding that permits a
fallback instead, which makes the driver change unnecessary.

Link: https://lore.kernel.org/all/20260628095500.29810-2-hugo@whynothugo.nl/
Link: https://lore.kernel.org/all/20260629-cope-hazing-0523f9387b0b@spud/
Cc: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- sent on its own, out of the YourLand CodeBook series (Heiko: some
  trees apply a series whole or not at all)
- subject prefix as the file's latest commit; no change to the patch
- Link to v1: https://lore.kernel.org/r/20261216135757.2179563-4-weihong.guan@gmail.com

Sashiko noted on v1 that with brcm,bcm4329-bt as the fallback, the
allOf rule on reset-gpios doesn't reach this compatible; the same holds
for the existing infineon,cyw43439-bt. Tightening that is a separate
change.

The patch was written with the help of an AI coding assistant (Claude);
I reviewed it, ran dt_binding_check on it, and the board runs
Bluetooth with this compatible (on the fallback's driver data).

 .../devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
index 5c44d84591..82890f5fc7 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
@@ -17,6 +17,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - brcm,bcm43752-bt
               - infineon,cyw43439-bt
           - const: brcm,bcm4329-bt
       - enum:

base-commit: e3671e6b14eca4a112a8f4ea8bc6e43b31f5131a
-- 
2.47.3

