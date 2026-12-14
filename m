Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276340;
	b=Sg/voYLdEo/hFke1gifTed8yUoDHGfO4uCoLr7lAc3rcbtAgzn5RMHbM5vD069H9DNKg
	 TcdZbdRAv1dY//2MTu4TN7asvYhR4lAu4YiUyeC8EudsYy/qFK4GdgGqrqWzoKEqYHzjF
	 5XgLwJMd7WaLuEdFTcNgBNMj2MjIKJ22AL74MkNEiG1M9nUVTJ6tcBjhxBb1en4X2+uJO
	 dCQakI0vJPlXYutnP6vG2MA9RdDs7eJtMBmhNI/m+Y7lBm89f6NYXS6h3+3fheNqguHtj
	 sLlxns6yWUiVU7H1CV0MlI5KBP2CelyKIJEtqF6vjJQ7C3A6hioA6zFZzi1h0rQjSqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mdf9ooi44XCabfOjLm9mGB0lymwuot39nHZK9xc6n2A=;
	b=Gk55a83F/H6uPTSqT1IBKyrxHrBm8Suwo8KPrEC1QLNqaops0eqTaBBYgIoGoCQHzRxT
	 PHFOQqN8/ObyD3UE0BVx251MpuFKPulmhFP8mJLDrAN+J2frcI1CuwVdQ3MmuAud8pCUI
	 OtA1eG0kSeJEGQKBXUS60+bLcrfsXcjJoJ+s3ALyBTvhvRWVqOCZ8W3CCs8sU2Ic2IeWI
	 gpbZEZL3YmMJcOmIXC/trpwyVAJVLjdMYRHXSnBxupd9Zx5OV3uFIYNsr5dDLYtNK3iKK
	 QwkUUNX+iSujrFvupPQPdHqA/2FMrgveVtiK/dk3qKD6EdOaLZ8s5lGn4sjU+yxt4Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kigN8dMS;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0DD606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kigN8dMS
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f03f549e15so2310727e0c.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276338; x=1797881138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mdf9ooi44XCabfOjLm9mGB0lymwuot39nHZK9xc6n2A=;
        b=kigN8dMSssJ1mXnZBP6wufN1K5OcE6+iIrlO6zRpzxL/kClEN9NhdEZWwsfJWM+WAj
         F8ytX4k/K4FF6xy/ZlcolQtEEN3ETpZbfUBNeA3uluNCoEU/xTAreep9GcQ8IwkyzTXL
         +IMZh8B4g9Vz/dUXmUCtI2A0RblfBAcyEwGTnrOWtQr7erw3f190+f9Yp0LTTm0tJsQs
         cRZLvsnq94AOMh7pafF++XNRPatEvrfH65fTOUHK/dIo3RPU/wgkg9G14kVvinn3OBgp
         F4TOdPdByox8Gc7/foyJV1S72jj9ZjMZjmqgVF5WDP1N6Hb2lIu0VvVos3upeo4++xwr
         aCow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276338; x=1797881138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mdf9ooi44XCabfOjLm9mGB0lymwuot39nHZK9xc6n2A=;
        b=DhC0p57wrEYvHjpN65i1giclZcFhZy8cZeacc+cCSAiXxOrPCkX+v+zANSF4j+0QrP
         er8eMflKuOW4/XgUfti6HiVWkZHEsiIFfccS5s8d8HCUrFOZvh2j8VTmlupys9oZDlZ7
         4K1UitH+MbOrQjKqNABA6YCnCymxo/mXk5asCDZ+09HnKfdvRJylG/GJDtEwNrgaCJnv
         yVQZhwdy5uLdvk0l/DrUV224rXrda2Jvh1dzl7iLyShjcAyvldP64ji9Sol1J4dceRZm
         HGDvePSEoVyy5hk0cL3NiC1JRKxg5gxCLjT5siSWSabb4C4L5AIH8vsMaC28TH0Yy+Kc
         296w==
X-Gm-Message-State: AB4q+uHXkOCelrK0Iw8eryKvPKEkJzhFEuP8ROCc9+Kk5RvpQBfjg+2e
	tip+Y6UVypeiK1ykuYpanbTnEefkASyPTqmfK+kzXZnbYVoKXmGJrAkyVIM36YYz
X-Gm-Gg: AZFdTZdjPvBAnWFFDsWlKL1pCruNaHDQ7ywI+NjwWX6g9RvpyPMVeJofmG/cIgJ4K8k
	yr+hNCAsqwXWP3g5eqb3w/e34J8oG6bD46kMmuL9vCeZFENFthrMT6NYaSKT8nHDbNf7o9SsRAX
	PvZpkWnMJ3gVvODhaPODRjJ3hFUgSyBXyILK1bvLXopD31I8KpsEwk2upclWCzvWoFZBtgtBsH1
	s4zSPbt9/3xk/vpV48ScpJvg3ktPxIHNhnl3HK71bN13RIfk7AjijCTj3C7a24ciRkO6mRrrt4h
	4fcD438mBNoRjh+5air0uM4vdmCth2Xiy7Q0TmGA+rU13UIaJouGuU6bs6VvMzAB+2LignJSfr9
	vgRx02g3aggafelSIJ0q7f8a0PHj9nss34fexIm7Ks8KLM/qwyai5+J00kNzcC0i0ZllSX9g0x9
	MYVCN8OJAygrrutnGIOFy0AI36JDDgCCC13sNa6zWbSzgY7ZPC28Ph0TJelnKDCtjNlKTo0u5Ex
	zjTltpbJjoXQAeZKT4cusCMQbjDjlgRnUItIu2YjBs21AZ8VVxDVqE2ja95mdM5mUoaN9LVOUUi
	BK5OVsyD5g8QuOCpD3LIlTAshH7/8TO671J5z0ZXDTyn/q84nnCirLk+SVSmRMTO7J3zq7IJbXe
	2g4BzqG040QU2cLWRSrN472RTs4d5ftMk6vOrlGWA6O6gNT3JyuSCATXC/vbcuYYpFVop2H97n+
	vR
X-Received: by 2002:a05:6122:d0c:b0:5ea:d03c:f0cb with SMTP id 71dfb90a1353d-5f17e797a34mr4689344e0c.0.1797276338602;
        Mon, 14 Dec 2026 11:25:38 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df326f9sm2109327e0c.3.2026.12.14.11.25.37
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:25:38 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 1/4] doc/org.bluez.MediaTransport: Document Broadcast Sink QoS entries
Date: Mon, 14 Dec 2026 14:25:24 -0500
Message-ID: <20261214192527.1170503-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214192527.1170503-1-luiz.dentz@gmail.com>
References: <20261214192527.1170503-1-luiz.dentz@gmail.com>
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

The maximum transport latency and the retransmissions of a Broadcast
Source are not sent over the air, so a Broadcast Sink has no Latency or
Retransmissions to report.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/org.bluez.MediaTransport.rst | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/org.bluez.MediaTransport.rst b/doc/org.bluez.MediaTransport.rst
index e50ec3f200c5..1343bd83e846 100644
--- a/doc/org.bluez.MediaTransport.rst
+++ b/doc/org.bluez.MediaTransport.rst
@@ -332,6 +332,9 @@ Possible values for both Unicast and Broadcast:
 
 	Indicates configured transport latency (ms).
 
+	Not available for a Broadcast Sink, as the maximum transport latency
+	of a Broadcast Source is not sent over the air.
+
 :uint16 SDU:
 
 	Indicates configured maximum SDU.
@@ -358,6 +361,9 @@ Possible values for both Unicast and Broadcast:
 
 	Indicates configured retransmissions.
 
+	Not available for a Broadcast Sink, as the retransmissions of a
+	Broadcast Source are not sent over the air.
+
 boolean Desynchronized [readwrite, optional, CIS only, testing, experimental]
 `````````````````````````````````````````````````````````````````````````````
 
-- 
2.56.1

