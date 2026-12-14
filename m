Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281336;
	b=u/kadAp5RdpCJ5H7az3DQP2H6wKXOzBg36wO2Xwh+9m7pyGGR8FpEC++0ogkkg/WT2vo
	 isn2gYqgzExpdTHu84MUYAHsZmSIFA2XUT7RNzWN+0ZMk4gldXXHXK6zyY+0dNuZ706F+
	 f9sRHxlvL57jp8413eTqmuRuBCUqBsea+sCy3tH09yALAdMUM5jHTBMMxNkG6Othae0u4
	 bqaUNlHpfdV4hqCZihBkE904u8aedVn1Rzym9tp3xx2ptdZS9ociYxcFOtHZXRjOb86CE
	 NqtDL1XNcmg7MQs6jvKq9BXP3sHKh8lM3BvT5Lqz2Vg2hsMRyMOQJHwA2NDy3QemE0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9vgKO3aHNZbLieic4knbkvO+l4Y3RTaCTS3j3wNoeXs=;
	b=rt3/osJrVkcvMVCqCwffbixCzX7sfZSGZ6SpBxSBxYjZIk3Dx/HaXkdU9rWOhBMPHk78
	 O6xCF2DfXDJZO6OvWbvMvNw+rkqPufS3IXXNesi3SzIlZVP/UYtRSZSnW8zXugPYgkqQ8
	 gkh4TNjJhtoXzUTpkJNiYLGJt659qdhQQQ+rxbFnsPfReEmHJmfqNXVu5ve8r3jHvzZx3
	 EcNnEc22fvP87b4Dj2THWvwJ6AkVOp9LVmZqzvLEjKb0wWHHQsGSnpsTvwfau6X9FoOif
	 OIwVKZtE4HdIdwaodpKheM0ldwiZdBJc3LKxemNYCFHj0kmQw7WElFzVBAX2MV2BFXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2aG4DS9;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA3B606A33C
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 20:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA3B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2aG4DS9
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-99075306daaso2153269241.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 12:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281332; x=1797886132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9vgKO3aHNZbLieic4knbkvO+l4Y3RTaCTS3j3wNoeXs=;
        b=e2aG4DS9XBU90YVabtyxRUouECW+1acUvqzcTINwWYcEylN1dijyMfRYOjxc+qG5Pk
         NDPtxaiebX/RRJgX4E6axskPVdUuhJSysLVz23sKFpEotQ5AXL6sUHaijsdU84nz0l9v
         b6pYZ9yJaOnG2ohOruRmGsYZStq0k4agY7vIrGlRUBLvtRJDL+ec6tc6YvcLTueRmNpU
         eoKNYJaKqRcwdh5DqhFf0af9j/QoZZGMn8Xgz0VID2dbtThWiHVaPfQUNFIalXjztIEM
         L8evhAA4L3S9Dyjotzewzu7lGRKINUWynnc7KlA4dvg5wder6mMSiNv0TVoQxlnUwGal
         pz+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281332; x=1797886132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9vgKO3aHNZbLieic4knbkvO+l4Y3RTaCTS3j3wNoeXs=;
        b=K7adqLl/dmDefDmcrof3RT96bgZmQc3PA43GANWB6iLPfneZcvDbyISWohi2WLa1qs
         1k8ZxP3DhEniPE1yMr64bCEt3y+vdKdDdbZQ8fYimIe+IHACEPmF45KG2d2exB2BH8Kf
         yM14pwOt2zygL6MAhKcryck1T7FSqIZVbbqtLs4ZNEiN9kyt+nNFRJe6EUMOilf1wJsx
         213ATD9dF4KOVslqaE1zK9TccXn/Lba+7RgSJewWtQqD7zKxvHOXbGRPkgYvsGUseSfx
         xzYuo4n4nrZf8Xj1EiVYmgsOkoLTmi42mwkJkFqY9eQQECCBzEd0RVArR0mYgKUv6vDB
         tinw==
X-Gm-Message-State: AB4q+uGCC9+b92/j8w2dygaF/4MFTanHTsmGOCU2cC2FeP84cKQkP1kG
	fxtPUygTjPA2lW7F36jQXVDz6rhjNGBn9lVobGy230rSOTH5BrWYTAaNwirTBTmc
X-Gm-Gg: AZFdTZdrIuTZzM5+rQDLiYymyAmK3bSX5qUh+UId5X4v/jVYLxNrTc3hhJvHIo9vqvl
	7cEeJ5fhL0To1apOcQv8dCoCTCukNHTa0VZHGacfBvFURuGhrB/JOWKVO6zfv99vDsGAaJmFocK
	TMJliaY43AVuQgIv7L+S6oHRjObjDPQBT7cpQ4NzgtH2aIrKZO5vGr+6YxYFns5R34LaZsiLDJ0
	4KWgOYb3GKGf0mKo+3orxta4UkAM3X26SSA/l6ju3q9xnrqsDAhMXN9ReQfPQz2WissK+WsHUh7
	6Meu+AZUffylvN4bIKeUxleyawRif9wj4oDFspqLQYgxaNTxRfxw+YRxAAWNr3OUpzCIBydrC57
	zHte18A+P+hw5PIq+JAR1lvJrViLue19JqNOPFq/meL2rSzNAB4THRkP6YDs75hvczO0YfoufAt
	mLgV3wW3cfrH7ZdxetZATPEv6JwL6pXdIMDnRLsYlZvcQqu1EsEua4j4k5yLnYifTJQbhIUnsjC
	SMieTQPTIKh73esI59gRY90eXJeXDUPYa9Jrt2qRXEoSCkxFAjuf0PoQDW5pZKJftdJNdYkTUyu
	AT2ERJdJJXSvL/qnMqpl62BIOZ2d7PUEcxWfbnnziKhme7DLIA49ES9FgOU0ssWrJPPPxj7FpIK
	+ww4k3FkAPwYr3QLJbDGK38sCOMaqwrSPMfa+RQFhmexMocRJ3x4juSE=
X-Received: by 2002:a05:6102:4189:b0:7d2:b199:6710 with SMTP id ada2fe7eead31-7db8e1a210bmr3878943137.15.1797281332007;
        Mon, 14 Dec 2026 12:48:52 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993861sm2483456241.4.2026.12.14.12.48.50
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:48:51 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v1 1/3] Bluetooth: hci_sync: Preserve errors enabling legacy advertising
Date: Mon, 14 Dec 2026 15:48:39 -0500
Message-ID: <20261214204841.1369990-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214204841.1369990-1-luiz.dentz@gmail.com>
References: <20261214204841.1369990-1-luiz.dentz@gmail.com>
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

Storing a negative error in a u8 turns -EHOSTDOWN into 144, so callers
cannot tell when suspend interrupted the advertising update. Keep the
signed return value throughout hci_enable_advertising_sync().

Fixes: cba6b758711c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 2")
Assisted-by: OpenCode:gpt-6.3-astra
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/hci_sync.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..49d2c1091d7b 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2147,7 +2147,7 @@ int hci_enable_advertising_sync(struct hci_dev *hdev)
 	u16 adv_min_interval, adv_max_interval;
 	bool scannable;
 	u32 flags;
-	u8 status;
+	int status;
 
 	if (ext_adv_capable(hdev))
 		return hci_enable_ext_advertising_sync(hdev,
-- 
2.56.1

