Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429508;
	b=f2ffwbQzsYGNi5w1pzx0c6wpjGy60Na5K84a82NOlz74IvhJYIGRKgQY22HHa1z1sk5j
	 8jg1Uc/1MWpwbIFKiy3ZkwbMjbfR4QFrN5lONxuUc0JStUOLJFULvU9b533X6Bh8Z4rO1
	 ohSH8RiP8gygsfIpKa487or24hKdfclYF40n+6D+wWl5oCQ7WvTHERZviUT2lEcnbYgSk
	 7V2rfuz/UW0geUofBEL6UVme3QK8C9q1OAOfKskt0TgyplhtwP/Pofe46YOoIvp+E0/iu
	 oBMRp9KaihXEhnL3WKGxI8im4MX0NAM0QQ5im4JA8Dnr9qqYYnKWqt7aJba/sgs+ZVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
	b=QOEtEFfgDu7sF/EQsPocqLs7FK9p3Zhu4dzodylH9ifnN9/kMxkG4PEMI0LNWXAcMkZN
	 CVfaC8EEPfiMEIF7eZ3bMZ0mEONNrCDESO+rNQFlB+AazK/aicAg0r3S0BlMxOlxFRR9G
	 RHs6JU0I0mjU0AHhv74Ja1BAr9l6S1u5mGhtpzNnxWTSXQLrHtmoqaXAMBKbXdQ5pnNeY
	 Igmodn6jMuCMobHzVFLBLM+7QWw1dZr4wx/nwSqc+jQdeDnUaPfMdt1nDESwDMX2CKy7n
	 o81OUpUrdf/rR6zTti8MI4ZibVirbAc7TmM72RmSoIwo9dwH7dj/scRMrjUJjHyvzRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w8RjbA/O";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F85606A681
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F85606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8RjbA/O
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso2999403eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429507; x=1798034307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
        b=w8RjbA/ONxRhiaVFCwVqdAjQkWvPNV6rog8brOVPLhwTAShyNFKQ1oVLVTx8WqMahR
         ss4cyogJQWoinnjB511NdEh5swDKM/sAqiqHxNUjOHjujZimN0fjhXLSqqqR6GKWEvko
         coHibQjxWgUL3bcWrmfCVLKlIIARyeQfvD5zNX9oJcYdE/ane7POJtH2jgPZWUD///Jq
         kMpWtpH0DC99xFABNmtlEXDlDI9bh41clUQbfyd7/Vl3QLaONVQYGlX48kFTER8un1Kw
         EJ/6YKlL0V8NhookFfBNFHz8sh0mrWRTKsLLU7dr+HnsGBfUB3Jf8VPZobwgXH6BJ4ty
         B5DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429507; x=1798034307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
        b=oRyy7iMo0ANAtOzI4L1/0oRoWkQubYi35qMzHZ3snu59PjPY4I0PhRQkcdS36CZ7dY
         SlMvotRlc46bKTJBPyLEALGhKudmQL2v4L9n5dIMziBEf3+mkY5U1u0K6RskFZEuNTMV
         lHVHwBPNRIVVnrWFtw4wqzrb4t/dmYdplLS0FoBsswAElUu2QQWhky/fsYYEHxLAgpSK
         jbhGC80i3K80/vWhUV4E0DtW5HIlr7gkQ9OH1A1zkzVb2HnX9XZOCGy79db8qVhn4zdW
         8x4MOPppARTPZ9WECASRgc5HvxSafnsEXPFhCt7alwxahmKE4Hp5nWOm0usQV3d7fjCX
         Nzvw==
X-Forwarded-Encrypted: i=1; AL+hErE/IfmFgB5tbYdyPDccWEqxqvNb2op3WXV5OdIv1t0b0aegsBRaToFCJldBO4usN5nT1TBVO52Fjcf8yumJL+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrd5MS5gESVJyy57loX1aJJOt3oWOhhzr5e1Fih/8uUarU+DB1
	DNscusQUWbIbHrfl+aK7PmIwsxDWck0wY3CXS5UhxUkUOUucx4I44W0L
X-Gm-Gg: AZFdTZd1S36hPsmf0b9UplD9SeEnrR6zIZDVmDjFdctYb+MIzddtoHT+N2qaAik07mU
	qR7kTC0F1kYXgWamnguW8sgyqchHEYf8XhWb0L9iEhSyjjl9kU1L5Dc1tLjjooqyMbJqjw+lTLB
	MS3Endal1BoN9K9uRNDkAmtHV1+s/TvHhLvZXnfBz+viUuZ+r/UhCXwDkQpdV5dGe+kirGUd5Rn
	bNoSq2GGVbL2r2sWESIydGcvE2eIxvT57oa11KspCFwMB1otB+bqgGqLzdBIDNTuL+I8oLrt22d
	DAFoOhVyA049tilVXPYKQnHoakZqd+4XN5MaliRzurRxsiBv5hJGyU+ukkT8o2XTcMgugAkxGi8
	hanTDtfkJtjUjfwxmGIFyZGsHWAqsX9baaURYMxGO+6b+n6VxHgrLu98bcXxLh65vGBIMBvYiNm
	xEkr1TcXjhX7eBlMMf6sss5V0RctrpGnZ6V1RNJ3NYxGdgq+7NSm3vR6HIcuxOu3jpl7rzE1eDX
	4nz4q239N8jxnhoUpyiEO6/XCvnx2FnP72vwzNE+9kL5CFCFtEev2a7AXWSWrufTGBVjUBuYhcz
	V6GBXHAZTd224jF81aVcdoooZjsLPH9O9qMXH0ioylsRQpEjdcKRBbAsiA+gfCjSkVMvJFlro+i
	UgPKYmrx1Ceuof5qz3p+wEdBHc+KGy3NYFGl8cp0wpA==
X-Received: by 2002:a05:7300:320f:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38a576580d3mr3082100eec.13.1797429506921;
        Wed, 16 Dec 2026 05:58:26 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:26 -0800 (PST)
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
Subject: [PATCH 2/4] dt-bindings: arm: rockchip: Add YourLand CodeBook
Date: Wed, 16 Dec 2026 13:57:55 +0000
Message-ID: <20261216135757.2179563-3-weihong.guan@gmail.com>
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

The YourLand CodeBook is a laptop built around the Rockchip RK3588.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f..93d0a75fb7 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1483,6 +1483,11 @@ properties:
           - const: xunlong,orangepi-cm5
           - const: rockchip,rk3588s
 
+      - description: YourLand CodeBook
+        items:
+          - const: yourland,codebook
+          - const: rockchip,rk3588
+
       - description: Youyeetoo YY3588
         items:
           - const: youyeetoo,yy3588
-- 
2.47.3

