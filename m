Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429507;
	b=LWIL24TXM0J79A5OBbyTs4Lbe3J7BCvBMZ2D0XIJ3DaP0kli6gQ+WmrrMyUcoEAoXblD
	 VfdAD8CXM8ESylp9gi+nK3YdmmopPW5ges0X7umxANlxY8VMFBIXTW1Yjp+wyIUfX6VPB
	 sfFh79OKTfsHgT2+zqjAOfkNOgUpdNWC0nNrcy/JudDqJwSy9VywUERdLt5csbVFdJDG/
	 3ahYIB8H3YvdgWhO686qUyRxivCL1B8g3Vy/rqLHER/f4W5KYLxeC9SkCAPGYM6t8fkSr
	 3SG//kJOYbf3tfT0CAMwKaAyeQ8fpoOcPDJDhjm51SGbrHhe2OEyNQJbtBddhGyl62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
	b=I/0wVmD+yINOJbuQCfDe3S9CihnWcv9Rjfg5ytGiAKcSRTaussOpu2FxaCoh+/owbJUq
	 NZwHyNkNsBPAJ7KcGjELFRMoFnnzVYmNRSxa1ZPySZTEdebU40KCePEs7YzpMhygIapt0
	 BPn+f1VzCx4NBH4id657HkD7KQcWvJERNgiZzToiWoJEnl/4xJx6o7FL2SREteUKznPhD
	 6G8MCQhXKFfpsSlPJ4qOM5NkQBInd9EEH8m8rhD6Ny/CZNOC4wtAGgTDBer6Omsd5K0Yl
	 LnKbCOoRCTC12xvuYr6kDz3uQ8AqhHeSw3XIBnVuRuZYT+5vUDEO9IvAmzkBlOrYE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOWzk6Wm;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9975C606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9975C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOWzk6Wm
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso2782220eec.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429506; x=1798034306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
        b=xOWzk6WmHwpGCDZDRfEj4lXV1DREtjsX5MnKub6DIZpJewiss/q+2fKAh9j++764Zg
         BBhWlM7/lgYFATJYYvG67AGl06xhLflABKDIviJOqZ7+p+7PJjXG6N5fjFffx3BLWNth
         Ff9jy4vq25zOQ3oNFu7C9DCUuNCG9f2KblS78HKtTmMJh9QwGZ/kCVgL76tlxq+u6hSV
         FNVejHb/ibZ+WukDjqy+r3U9yQgojJzG4wLRk87cYOtMeDeH4PFxKrZSjcZfo32oVFFi
         gay48xJdJK8L+tGLy/tZDESWv/7JKxLd+S2JjZs9eyqXF7vInehLY+GiidFFzgqXLVDW
         vFSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429506; x=1798034306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
        b=idc5YvLhnvQQy7mtvOis72AeJNuI6xeyWtbdhwz9wwtzLCLpiDD39FQv9jaEgtagxL
         wmYvwGaIoyVSR5pNY7A26KGiEbQEN9tqCes6rDP9Mnyf1fSehE1cYW0NJMs1/Ga/C6L7
         C47JDtgsJieqG1YVTuXDwr6LR8/QLwqQJt7Gv9wenFivaVoSQRmLh5nUjU2gRxmQ8fh+
         3mEhYc9a7NFteOdWCLOY9dBRZA0sqGzkZVacR9/PxCumOnbvkusVrjNvxZckBCiGJxlU
         Lwbs4C0rNtghiL3aH93jtCtR1tMyr3ee2EUpJQpcJmY+Gn0HG7d4el4gnKR9VptQ3udi
         Jgtg==
X-Forwarded-Encrypted: i=1; AL+hErEiqfl0KkXCAS4wJZLBp5Svauz/vtH0HkbPNl4E7P3H/Zg05qNOnKK7RQx/Mzp5At0pGPldt3mtUN2sAJBQu94=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPE398boSq9yHEd1GuUmpEzvym6OUfQLaVRe5EPZeZrmq0Wqqn
	BLgzpEx/9oRcmMGlPo74rmWBvid2T8izm9eG58kQmr7VfcZjVPYifecB
X-Gm-Gg: AZFdTZfGiWLoGaWbPreYMyxu3VcR0mNOFe+i1JuWRXU17vys+/XvKPLhI3Sw0DWCUYV
	Zvu/NHU+h6WVv2QxFZHmnqg2lQDkz0etcrW6MZzbtqwUfUyH+YUU1M4fTrIC0e9jKN380GL64ro
	vCS/3eVgUfqqV91z7WACcrDNwQdw8j/GLD0K6lnqCKH8ZHTHnqzRnRhdph3lt1oQjIgcFh36yXK
	5ZDOBCUqqp3WbP40bOAMPtaFUqZ4KhRKMEfzormIPQ0Clj7cCxytAXQ/a+/roPW+clnR4iW6CdW
	L5uQvk96pD01ZhYJNojWDuMFQGRtBIYoebwDEif44CRsNEFphNeEb56EvDMKxCUF5vpWN+H52Kh
	ayHPyt56PkAe4HkEjXZ/sF/6gUJ61zBI3TGJ49QhGEs1yKXSrvbmgEt44XL72Ba2v/7eKfWNGS2
	uWBJBSPWI5q9oai+G3p7p5R8izvQJHsUAja6GAwv2qVhNSuUeezMHgygb1n/H5VTb5bfsriPtTA
	Ou0Bx9ECmFbm9Lf/YJlft41uExBrNYlmch3mWWNoDoGdXIFlt4W/CJCYl3vdAY/6+8x9QYoagDn
	YtQXiZy1ZEoSsH5sAEaGcGNRVAU9OFOkZHVro/qkFDjTURImASoETr1k5SUCWmS2QUAClFahdIH
	px/gNK/wYGo0bnCvM1EEK
X-Received: by 2002:a05:7301:fa06:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38a5734c272mr2805557eec.1.1797429505635;
        Wed, 16 Dec 2026 05:58:25 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:25 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
Date: Wed, 16 Dec 2026 13:57:54 +0000
Message-ID: <20261216135757.2179563-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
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

GEDU Tech (https://www.nanocode.cn) of Shanghai makes the YourLand
CodeBook, a laptop built around the Rockchip RK3588. YourLand is its
brand.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319..aacef48553 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1981,6 +1981,8 @@ patternProperties:
     description: YSH & ATIL
   "^yones-toptech,.*":
     description: Yones Toptech Co., Ltd.
+  "^yourland,.*":
+    description: GEDU Tech (YourLand)
   "^youyeetoo,.*":
     description: Hong Kong Cybodev Tech Limited (youyeetoo)
   "^ys,.*":
-- 
2.47.3

