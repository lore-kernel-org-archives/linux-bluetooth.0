Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921446;
	b=yD3qOJi/mhsCqH4EqHeKRsilrllnJqw8+sn2ksni5IAPpI6mz1GAsRwCYi3VW2WY49EL
	 b4VgW0nyN/C3lq4SfhroZEx/+0BDdGLEImL5gVWvUXAJmf9Db/yDxttEXT9RSO4Yt8wP2
	 SfunW2av5QSJZHjDis8A0G/bORJHQSEEWDLUjQzVIsKd3M0Z1WxWF4oJcsztGk5JqBbNy
	 aDwbSQCU7Wf9vlbPRs4vWs2Kx5X5lO1rxKeaSiBPOr7vqYdybYWyTXu5//+MqdhPuSnn+
	 TUX6wPkozI+KD0F8JpqUCWZyg1annGpI/QGcFPZwNQegVFFsS28ztqoWAyUj6sCQ3zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jvSLHPmSocsX0+zeBypFRk7XF79ZjM5q54b7LqYb8KA=;
	b=DzasRqdZMHY4vaANaDu3L/67tQnoIxrEKJ+KnBtnO51g04WJwKZxmQcy8y/zKC6uY2JS
	 ruUrMl+2EBJbw4pebp1ZpEWfgvUqQKCGnBoehlShMdvyz/vC7jPFJTyWu8dR39pFYGA34
	 +LuTmP7Ym9rAHF11jmyTqakFYs5TOvX/8383jyswqRmU5i9wYGaJz1PHAwHYoyYnhxV3s
	 lArbyXv+oqK+It3HXK1Xe9TgsZorgUMWGTKQETsADI6CUk6yMkY8LYnfq8UU4AtZmffH3
	 sI8/DWxT6fTB+0HUvK5A/D2aI8Rmgj4+jDpS0Pzun27YSR+J5VZh4TfxSCUezkS/Fdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulJd3zl2;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87A1606A684
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A87A1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulJd3zl2
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7db2037c561so52094137.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921445; x=1797526245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jvSLHPmSocsX0+zeBypFRk7XF79ZjM5q54b7LqYb8KA=;
        b=ulJd3zl2O1324D56q/siAggwZbUGZfZPFaxCzzqJgehgGr4YqAYYM23CGp8YgaXr9M
         ZGsKQkGuKf3YQbF96lp4JD533hlJ0rVtneLJM9sVKj4ThhTjgjhLJbqes+yLN3LW6yeJ
         8CMVyReSX1IRgjXfJinJ8lFlg8T9vIjFYYZfQjnNfRiw90fL5a++1Km0sMPQ4GahJj32
         p5Iz0CgN90+WpKWtDqMvNNsWFB+rIOEopugXpCxS03uQASUlKmYE7X1/3kbJWwpDX3UF
         e2SiIWif310qPfYgpOJGoMZQ4SrjWwhuWQtZ5UsoQ3+dllBrK4tKZtvzmyrSAMO9u7BW
         GjVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921445; x=1797526245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jvSLHPmSocsX0+zeBypFRk7XF79ZjM5q54b7LqYb8KA=;
        b=vNcqrSrQ30WzY3a98KXNuSzOHVg4QDkL/xrFYoWkqCRkXgX2uQmVaLDvB4uzYeOa4v
         QykURpnSWg65hqKWC5hCz9LWvL6azR/eNXb8AQYmAJeumivemlL/19hwkHgZKRkokfei
         Cq5emB6uKZ5Kon6/o8Jmpcgqrv5+hWmkBYIgvfGdZSRWSwwDpvgvJX3Uzyac+Q5ZMnSC
         Rl+mntp/Pz5yPlnRP+Altr2/k/UcUzUh/UpDQ7KQml/ueZmq0euaRb5BfOpRw4w3m2Zx
         2fxwKovWGemAOwx6rnSXf/a3Rwfwi8ioOiEzs15FpOLpzdWxig6ABdyxy2aOxrfvnHJL
         ff4A==
X-Gm-Message-State: AB4q+uGGw9WzNwlYDspc13SsWu1wNJc2EV8gSRMlhdJpy60ygdjJR22j
	/HSm3tbccK/JbBmZeOzn448YsqtJtHfCujhiWOxbR08lBtrLvEYTT2WegJ9t3XHh
X-Gm-Gg: AZFdTZfMrt2tsxgh+gCp5sHQbX2RpSekrnj/1xcY7InBUOuEPPizXlMGHwP3ybJI91Z
	VDo358S/2ZUu/2SXVYGh9siCZtffpI48WFwPQE+ANm+7Yesa1yV5511/LP775t9Si//BQeSoDef
	OpLmrgvfx2dK3aVRidR0/pbHSIc2PYMD7dTOMFUZZiFx/CEngIdkVLQXU2xMf/ygo9vA2w/xGUN
	4N6ssJKO8zwmW0cn3DH8y7IjSXDjwVRWN4srnKNiriQZ1zbovjChj3+0DYO/LzS/IDfrXByi/Kf
	BhU4hIWudgQYkgM3uULZZgtOI8NPzifu4tE70XxNorSOXWU5hX1R7PChQrkUiaP9l2DWFWNtZ0g
	VJXvShLxpTBPYeHciaAfaAgYCcZIAuzi/V9zjEagmRruCx0kTLI9zx28gDJzBXLc8ZzGT3S/5lP
	BHaPRNL7/Jqbdq4GreY9DXbYw212d12y1dA3hoQMLW738JNqAFVUE/cMbSCT54hUttuU2CQwDlC
	4R/ENngkzuVmRWQtyeRz2wPVCWwYpVr8ULyp/PenjfzB/SQBdP2k2GB+4TtV81AeRkG+rB3JHan
	ZHq/OgAF6vajccXNBelaXpCjg2q651HVTOUa6auuipArwilP4tP6Godmjla5zmcH1lhhNGRUbuD
	sDZzLruGHnzv0Lz6t+l/GFLxhOCTEFOFXyigSiC6nz88TC0kvL2lOVu8=
X-Received: by 2002:a05:6102:370a:b0:7db:1c67:bd38 with SMTP id ada2fe7eead31-7db48fb6ccamr4255114137.25.1796921444563;
        Thu, 10 Dec 2026 08:50:44 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.43
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:44 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 35/39] doc/functional-bap: Document unicast with inquiry test case
Date: Thu, 10 Dec 2026 11:49:59 -0500
Message-ID: <20261210165003.3579200-36-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Describe a unicast stream of a dual-mode initiator running while it
inquires for, or is discovered over BR/EDR by, a third host.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 211979c520c9..ed3723e61a93 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -306,6 +306,29 @@ test_bap_unicast_power_cycle
 	through the mgmt interface rather than **rfkill(8)**, as the
 	emulated controllers cannot be blocked.
 
+test_bap_unicast_inquiry[inquiry|inquiry-scan]
+----------------------------------------------
+
+:Setup: As in `UNICAST`_, except the initiator runs `bluetoothd`
+	without ``ControllerMode = le``, so it also uses BR/EDR, e.g. a
+	phone or computer, and a third host runs `bluetoothd` and
+	`bluetoothctl`, see **functional-gap(7)**.
+
+:Steps:
+	1. Pair the initiator with the acceptor, and acquire both
+	   transports.
+	2. With ``inquiry``: host2 runs ``client/scripts/gap-discoverable.bt``
+	   and the initiator ``scan bredr``. With ``inquiry-scan``: the
+	   initiator ``discoverable on`` and host2 runs
+	   ``client/scripts/scan-bredr.bt``.
+	3. Initiator: ``transport.show <transport>`` for both transports.
+
+:Expected:
+	1. Both transports move to ``State: active``.
+	2. With ``inquiry``, ``Device <host2 bdaddr>`` on the initiator.
+	   With ``inquiry-scan``, ``Device <initiator bdaddr>`` on host2.
+	3. Both transports are still ``State: active``.
+
 DUPLEX UNICAST
 ==============
 
-- 
2.56.1

