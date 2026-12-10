Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924090;
	b=i4JCXhill9tCSN6Wp94f38bimEzihsNHYaONgtV4EJ5TGjfKOjoYj1VfDd51no+xYuuL
	 W0+yOMjDaHqtxgD87PMq60+Sy/nMhda7EHIy1kVX3smrBVNO3Xf/5rtnDYG85w429Xb2M
	 d5fyZC4nW5HUvtK9mAwXQOTEYwPdwRiG3JD2e+PiXjcyokuyEAsQQYGwYWQJnoSnA51cX
	 yFcmxQEutxjPifR+kkegr5PslCerXgkbg+4387sm8Yv0kUjhUnHw/LdS07PMBQ3JMYf33
	 CAsRYMSgV5KLsr4kHmyVtgriqA5ciUOiTiCXjwJk4pWYEjX17LvdgQLbc+WnaZgJmHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=4pfGaMhNp3UX7ijn9epuENun/Yoq4hGSVfiC6ezxVEHlwOKB4pAp9EwkaFpNvswZR/XX
	 S/RV3fgUMI4iBQ4JNOYFEo/6eXamOYe2JozYrjCxYoeIg+Pkzd46C/3GSwMClovuehaXL
	 Y2Mmr8bBHRxLwxR0cEyFBazzRgU64FLUTimhN4rK90uOuBI2UzCDAVOzNwKXxpJ2DkcKw
	 nLTlwGW3VniW6bkhk/92U2r2vHwTLET1UJV569o3CY0hpCfyYUTibHhYM0hf8XNrxHnoN
	 4OwblCUtQ/ph16l8kP77505DceYWCurO12jMdktwsBgocxRWgqQQT8HIQKEhRfxaL7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7WIQHES;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39983606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 17:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39983606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7WIQHES
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7db1113ab5eso64490137.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796924089; x=1797528889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=d7WIQHESmV+/E+D8xn9mrmyK8KwF8/1npf+EC7JsOEArPTMvybvCJKU+SKyClzQIDT
         btfpV0QtDMtVF3IvbQBEnZKa1yciyqNDxU0t2KmvKn3KHZv5qGseW2AyoD3OA7VKYnz5
         h+8P/D0YZIXfhmI3IzRW2oOH6L5tboOT7HRii9x6bctLbQlg0UrK9Tl+YMGCwdffJZmc
         FEz2FVpsphQ5WduJY2Zrte4czPgmD+G7DH6V2SuRJrVdLJJJ76Cha3i+yJQw2nXGuGgk
         D6GZLNb4eSA5/enLwXRcW33gEtskVGu5Br8Tdlgkz0YywMIqHzuILpeiLT9RJP0wAp0A
         PK3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924089; x=1797528889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=VsitV3lMItWjrgVrStfDDOTJo5D3hXnDhMjv2QnK/u07gRetWO+ypV5dqP+DM8hthU
         oQHNUdnH/vszkQpzTQs5H+c69y//UB46vu2hMyRMZoccXxZTZErLZ3GyEN0iYeljxme6
         f6Werdqzoah24Cg0QhoNx0YyfsaozhB0z1V/ehkIzuKNFIaWs51EUWejGoLYTixKtE5F
         WqarBAHGZtRlZHh4KNNaIR8JTHVmqjfvifErR8lyzvBJLoyPYrhhKyI48HYtFrJeoNzo
         64sCma1fxJl+dUbVrSGLLfQ7yV5wzh1QQ5CwQKTSIX+ZVRW+YQyx8kK+Q0Qmg24Dj3zd
         Bguw==
X-Gm-Message-State: AB4q+uEKGmuEWvOAKskA97klCOQ1PXZ49OU/vQ7W1udxNjglAd4uR1uW
	PF9vSxwl6ruDsJOc1+oFD14VnJHzXcLAIfnhTVy0zMZlWgbiTm4zAXMpkbJzqft2
X-Gm-Gg: AZFdTZf4jaNUjaRjm2DW/R0KiM0WAvC9vl37SmnSW4Z5cOiFFvAvlrbr8Y9GppGIYoI
	LWn4oNk6ZgiqwCTMbWsXWGPtu+tf/srB52dqzpIxLNMPxzgjZZF6pmDD8iCOhHO9ubcuoGg96E8
	cNhZn/dwEx1gHTST6dq17N++qWvyAjuxoxp41D56YX8btMqkTzeoh/JCdEVwwpM10garizdN6At
	NafVoHR2F+pjiWpGUhh+F7Djct5lFCNOSxInY7fgb90htMVXndfuUCbzmGiUdgDjP0J4q/7r0hv
	4tpi1mkXF93ggY6LCSjxkZv3dTXzwoo5xclPIJnbTIn0cvPdgSuGoxjN0soG1Kpv2CF0kZSkI7n
	KLrLcsOuDdAy0/Ft0xmUWDHpcIwYICV13yrtCIntaWcPKcc+cMDOin5gPvdT2rzEGTR/zL4mPcc
	NYBjcLIanjS0hErW1ouRr+iGdExYE7JQWxvKNEHbJEr33mZD7WWcr+ZnecfJCQWDlqYXdZL2Vty
	joXpFDUu7QyV+bqYy77/2GRCANqkarZ2fHb+BPenkidhZ8qmX0WG35BR71l5LCcUnAQw9A4BJNU
	H9XWKWod/eczbG/OSGn4FSgZocybS9x6iDlpqJb4SqO6xPO2Rge214cEbOxmjW50DSe60Id1ewt
	M1VpYyHx1ruBQx1/kQ+a/2UPVe+pgDKhIfdPYII3n6XAEzegiAq3U4PI=
X-Received: by 2002:a05:6102:b0f:b0:7d2:cbb5:71f9 with SMTP id ada2fe7eead31-7db48e69ef4mr4536668137.7.1796924088874;
        Thu, 10 Dec 2026 09:34:48 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4856abd7sm2381529137.10.2026.12.10.09.34.48
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:34:48 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v4 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Thu, 10 Dec 2026 12:34:36 -0500
Message-ID: <20261210173437.3632179-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210173437.3632179-1-luiz.dentz@gmail.com>
References: <20261210173437.3632179-1-luiz.dentz@gmail.com>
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

When a BIS of a synchronized BIG is accepted, iso_conn_ready() copies the
QoS of the listening socket over the one of the hci_conn, discarding the
receive parameters set from the LE BIG Sync Established event. The socket
then reports the SDU the listener was configured with, or 0, rather than
the Max_PDU of the BIS, e.g. 0 instead of 120 for a 48_4_2 broadcast, so
userspace sizes its reads wrongly.

Keep the receive QoS of the BIS once synchronized to the BIG.

Fixes: 0a766a0affb5 ("Bluetooth: ISO: Fix getpeername not returning sockaddr_iso_bc fields")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/iso.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index e945bd2b33e5..1ce321c9afa7 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2605,7 +2605,16 @@ static void iso_conn_ready(struct iso_conn *conn)
 		}
 
 		if (test_bit(HCI_CONN_PA_SYNC, hcon->flags)) {
+			struct bt_iso_io_qos_ext in = hcon->iso_qos.bcast.in;
+
 			iso_pi(sk)->qos = iso_pi(parent)->qos;
+
+			/* Keep the parameters of the BIS reported by the
+			 * controller once synchronized to the BIG.
+			 */
+			if (test_bit(HCI_CONN_BIG_SYNC, hcon->flags))
+				iso_pi(sk)->qos.bcast.in = in;
+
 			hcon->iso_qos = iso_pi(sk)->qos;
 			iso_pi(sk)->bc_sid = iso_pi(parent)->bc_sid;
 			iso_pi(sk)->bc_num_bis = iso_pi(parent)->bc_num_bis;
-- 
2.56.1

