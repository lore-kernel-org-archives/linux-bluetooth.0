Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937148;
	b=daUsu89F0XLDIpP218uwHAev64XZ67NKXArGS4OZu1CTnNDhif6y+24XH9XBVsvXbWfY
	 8yTDuRrRBHEjJbNgyHtoIRchsIMQlQ5mmHUGtSYH1mS5lz+BEPuGXXl68MzOV8izYgayP
	 4N+gyZEdfCNng2ys0/YDztRkgkgMNBOS8feF+EXScIFPtVSTdIq89EWhdewH26Ze1smVI
	 V9cDd0brME/suUpSJXNtY4t4cJISHiIBpsx+VvNTxOUnxNWMQiUuTObuVE0OmZQPu09l9
	 v2waw1g4FeCrzYE0/gGV2jtDlC5q0A7XcVGB1Voh0hhl3GxK2D2mSuE0oqWCzOeCL5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jvSLHPmSocsX0+zeBypFRk7XF79ZjM5q54b7LqYb8KA=;
	b=IjSahSFh7FrrAog7JwKuLcVu5xk/jHrrQsIzKiNYqIQRKmPpx5xAOPqbPtjjnmNqJC9t
	 866hql6X06VzhgBM5hWjZTE472xpJjrzzE4ND45JtknoSLTcvUiTWy+C3U44IGkGbSV9U
	 f+xWn/yYWk0aAyA7usWIzWndu71oIIaT/uQ4HhTlVwPt5J/epguQbJ97VatqE6guliJ6w
	 cRGy6gmmxzV4aELuOb7CXjAb1e8L/ClzNszPgiFJVL+GZU9h+eMgOVLorlEHMLzPkNu8+
	 nPfmQKTEi3NksoJCOH1Zc2SS6rrdHCN0EZKcXH0vThUWHKQxkOYLI4BLCD5pKcjqrkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=um++ADXU;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8694606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8694606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=um++ADXU
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f026820b37so98832e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937147; x=1797541947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jvSLHPmSocsX0+zeBypFRk7XF79ZjM5q54b7LqYb8KA=;
        b=um++ADXU7f+sOmHzVvXleK/UOSxV8WKR6V6MPDbSZ7zULq5qK8hqXDzqCM6XWymaGV
         U0oA7KF/eW+RCthSuOYo2JXxK+rfZlwLaU76q90XDhf0D6g0hwjxRnOXXtzW7u21zLDB
         Fu/5IdbLD3BOmLkNZKZhNJVPT+ea+GpWntzaKqG2WOQC+2pW5ai4asJbgA5F8hWOf47a
         GOAVp7W3k1ZIzPzNgd0Itb9uoVjZsMGDabdrjJdrR7mU96+TZKvJQV8ZbExyWxIMAjfF
         aihFj3TPw4/pjM2yG84x4L+CPZSKDHfT2gBYv255QCu17yfuCnpm0lDSSYYWDySOoLxO
         2M3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937147; x=1797541947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jvSLHPmSocsX0+zeBypFRk7XF79ZjM5q54b7LqYb8KA=;
        b=kd8LdGWXRPOG6y+8NW0QKIrd04+OuZ89XHXILoR7RYkftdJa/nT+Tmjsb29xSX4XI4
         R1IfHYe47EX60dwSoELkVrsOon8z/TlUdU7ksiXqTWA2TiCm2Ngz1HPme4PgSdFh4oEK
         0NWdVHh9oxy5pr9+3URocHrgQolZUF6R4NnICcbUVD7aOQzCwqqIK6KA1nhI1c50PaWu
         rSwh209VWrdciL+qNnA5BiPWX9shAZs/dClnLJSFBmlBrCpIIq4t6AFFj5pLXJTUNeTg
         ixc2PvYYZLd1nlY3+WeFfNDCGJewYVCiUMOjq+uylMTJqMUWxDyG2h49OOw9VfG7+5+d
         LyDA==
X-Gm-Message-State: AB4q+uEyAEul4yTvcl+gMf/1CcqzyeBReEUnkSdZNkVpu5WQvatu+dvd
	WxRIybdsFFCg9fZSjF2f+f1Ninf9XPdwzDEF+u2gpMueregOdVnEfe6QbCyP4iJS
X-Gm-Gg: AZFdTZfnFHphbtw5dVfrS+djjSHpMIUYvqrmMOlB0ySdb62s57wa0LqCLJw7LljULIv
	EZ3N1NRvSYLp0gTvHAF+J/nuGQwiI9p7ha5ICsJ5E/+GV1d/bRSKKeUZijHRIpA/RqdlH+AMlCQ
	H1SEZD4yMb02zUljjdsDcFxYjegyTz5oU+mJcyg1UQcR8mqMovHk5th8YqiAF2t7pGtkVXImvNO
	U3sfwKvVbaQCdm76TQp0MsH4P3GaE9NBiYCsTYHRER6zT7sFCf8INZTDrw9goG/xCg6ju9aEJm0
	nyRBYWWREHVKrYjC3+U9PjFnwbGQUqh4UvGny/By64OgnWS17ZEznPngkXHK6CceBUtWurg8v3d
	pohvmnVrpAaHzgleEcF81YLINx3YCV9WPjyjbd4jodkRfk6oXWzi3YMIws832ig7tc/yU5TFvaQ
	yZJTFIHwQVNbHG5clOHu/nabhmZTq0i1uCzKquHakfrsig6IH01zOme8aQWHaCLU8u6ZGQtz2Gz
	rvLYJGbsWlLjsnaXrVqtsM9ZSC57Sk3RHI3BfUm1GmPExyG+XfKo1enC8jLM4+UKphgsDn5tbwn
	yCSpXTI3OFCYbZJV/WPvd20YVNUjVMGbJoM5PCyyiC7Islui7mwukAOqglppLeEWbhDs8kfY3MW
	rwX171WJt/JIEMKYkvYFwXKLsQ1TqVjmUGfldQa7inP8t4FmAk9PhwmU=
X-Received: by 2002:a05:6123:2ea:b0:5f0:4f22:b3db with SMTP id 71dfb90a1353d-5f067491e80mr702363e0c.3.1796937146913;
        Thu, 10 Dec 2026 13:12:26 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.26
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:26 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 35/39] doc/functional-bap: Document unicast with inquiry test case
Date: Thu, 10 Dec 2026 16:11:43 -0500
Message-ID: <20261210211148.3821870-36-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

