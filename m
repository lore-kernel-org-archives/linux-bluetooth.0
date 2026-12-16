Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429511;
	b=egVPFhZbRZkIH88lhkZWhi8GacXJOLnoxaeKyRKwsU8zdOocAaReaGY3Qh3Z9inCxDo7
	 YKYgl1dIhoGb5HNMOs2u5Br5dn72TDN5SPbMNyxO4fIxGtVNE3Z0JPBk6KB8fAuD7h+T+
	 u/QHr+ouDd5WLlgvlU8ZnssL0BjDlWS47oHiGSHfReiDpXBCRAX1LHFCf5txtQcAM832S
	 cL8RmOhyEeT0+ddJD9vuodegesThL39RBezXfLNZrCv7Kp7KXboV2Ce4If7DsA0copJoM
	 pMYAWV40F+RVyx54dbJM2ADqXFUjY3fN/HD3vB+7Gx5gXfHliwxVCbADm5Fmtf/8gHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
	b=rfMJcICaLutZ98vTUxqtIbwi64nLmdr5ttuATB1zzE3/H+mJ9h99Uk067SWpSmFNm80b
	 gpYpXZlD0y9eZMMQQrrTdIeLM25hqWRKFy2hyUZ545FBJKnBVdHfj4NElRKL0JLjyPO3v
	 84P+gYk/R6XRb8yup7VYY5IasHrF9+AUHFmDIC7Br0Zkk/vOyf0YQ+oeIVFcIq+dTvDIC
	 Q+zXGHRhTlfw/+ZehkOdr+LHALqglA2HX+e9gsAc3sVviq1iWk+g0dJBpzHf5k545RUby
	 SVJIq/fZiUSYGwL/mJZ0j+UYgFcIqsqVZrY/GwWSrMZXahKQNMFgMXvABR4cNzxVbHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5cxhJVq;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A99B606A6B7
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A99B606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5cxhJVq
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so4930918eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429509; x=1798034309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
        b=r5cxhJVqS2nn9dElMyGkF+NdAjd60i72LpDObZP+jx+hqOjbCBLZHuX/WwQC+b+LSi
         j4YZsGcCT8po+5ucXHZieZEwTUUydV2mibSASsDXhLJZzCaLSGy3/TLHGpELlerabn/e
         mbkji/stUXuYM5h6jLW6v0mHvT7k137QiWCF6k4g936xyrj62eEnkLtaMuFMl6KjKL/0
         nYcY+cag6ZqAAeVyBUmd4PSlAeAicjLbSuHNe/CBYJzSu7Fu7qR5EsrzilI2KjpJZRRl
         AG6r5O0azlQ567vlpTMJSK7nz5p0hUVRYC51yWHtyB8NB7uWYQ9cUP0Skga7lZ53g26u
         J+PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429509; x=1798034309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
        b=pa6bUbUMBkK3FfIuEuS9WiloskTK+1HQrFaCJRtKr2QW+Dtvz8NWbXoMpQny13Bni+
         wY8xjZ/+w7VR7aiWyyLzi0Wf7UV6DdNDMYxFe5aVFJYNY5mEHWc/U5ysatQ52QYq3AS8
         NFoVU+Fd3C2bQNzk7/NNlBwz4kgHqyiX4XWxPPaRcEcLy07hZ/Ex9knfDfcGBLItm4fs
         xIwbLqitKE0+m86vthE+4qSFK//YMDkpGUpruMecikwgKM1Eb3BLVtUokL119NhRMYHZ
         ALDosvdPGGyTF5/JnUM9pGNnDTu/SZXzG9PswIENt1ppKMmy6nXPIFvg+BfiFgHT555I
         6a3A==
X-Forwarded-Encrypted: i=1; AL+hErH3FVjbHfnxAlV7I+ZgcDpzh/WVLnuswtArTbuJrikr7be9+x+gr21t1Mv5Bpo7YWLVG6GvXXxy4MWLvvW/Ylc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkjYSw60UBBXBLiOdYhCv3veFyksMFf82h5j+qp2b9rj/GCsmc
	55zvJpJn+uEvEuYKtKNpOUuaWIxBiDygxot9cZDT2HMdS8dbtcgA+DHd
X-Gm-Gg: AZFdTZfeHmoDBMIm4PxWh7BW8zZC56aLnw62Q5bX2DHdZf3UHMjeYtIvtGb5sIbawmE
	heMHsmXVDf1dxl0PeM4rBatEbSOhAt97Vd6XTkqQrTywKDflwR2c41xZIa6F4Qa2aT3tMQq6hz4
	6/d9DxWO9oI5HURzhwwbAMUmXz6ajL+iTMOoUJvF78HPBKwIaynx/Gx89j5KJ4Bxi3ENf2JxhY8
	N1ZbiVSh390lxtFcGCKp1PUbNCnR2AfiM9usD1RKDjEcqHSERafZboEb5R0WZtVoie3pwW3xbzP
	W0FCbdc0wNtBezTKvLPwXHZMS1EVY2PplCIZGdr3obDOQv47R/c/+ia7znNqNoPZhfyAXr3rAdk
	3+1QWle7O4NpdKIHxG5zQ0Q2Tlsazb3VByo4RiLyiu2HKsE6VbtBiq/DqCZP/E9YOaHmow9Zaq4
	7Lq+cVrUAtGNsTqVE6c1ku2KFuXTB9EXZxsX4u3kFvO4PbCT3+RxcbRt1QKT5kU30dom+EfA/T0
	S8pDrZFbDllZTj5wFCijyKmjj0Xl2iWr6lE1wMSV5JYzzjAFWnGhDg6t8317uOyjF7GIApzrh7v
	yKUmQxDRGVwzWfRL0tu6dgOcA+JCWx6qwUvZlpYPRzEHxvlxyvCsXQaOg169OO2s/vhaTmQHp21
	UK1px+aQeKLSesZt/lklG
X-Received: by 2002:a05:7300:72cc:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-38a577d22c0mr2823034eec.24.1797429508963;
        Wed, 16 Dec 2026 05:58:28 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:27 -0800 (PST)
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
Subject: [PATCH 3/4] Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
Date: Wed, 16 Dec 2026 13:57:56 +0000
Message-ID: <20261216135757.2179563-4-weihong.guan@gmail.com>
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
 .../devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
index 612d21123a..a0bcbad345 100644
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
-- 
2.47.3

