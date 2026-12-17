Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531645;
	b=CD0pitywHgnXd4nU8SSQiJc1Ng2tutGfG3Kr2d3wQ+ysYqB7RIjqhugSh1sJe0JmeXqU
	 NsTiVh0npZ/JU0pWhrvzalPAnJ7kr4+olxBfQ6h0eul/6gIYIV7EKAniiYkMy8wIggGLE
	 RIkxuEiYOgzmAhRfXJkQ8zXRglHbPbcJEUc+lNsM4h0Pithm7TM8J15oy+enKGKSAnnBl
	 0IiwJmofrfpPDDGczOFWWXFJ+oYJSGgndYUxxxvEF5byiEJgA+zvSQ5UEpTsYv2+7sqwH
	 fvZDg9zR8GN4FrwlGSp7WhNvoNS5Qtcdo+EWFcQXU0JC3gsoQvu5DFILiLTQ8l22/fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MSoRrERiE+hr3vXCHQeOr4du9Fi8y4FIAQqPAB2YXC0=;
	b=XY2JK1OVmmwd4BTQXZebXzJi2Pvcjj8VjskUPOSPdSjr1/yEQuSdNdqLrvr9k1YeWtvz
	 YgQNC/W2k5WK2FkRzJVS8UMolI2+xHfYmhZzVCniydSK0uZOEOwJ89RE1cDy90FDz8R+x
	 sL86Fzr/afU348wRJ0agQiMTR1HK0TPtRXq5TOLn00PgPay8FoWATa/V3IjfmkbNnegYz
	 oe3RY51sep5N5veBP9HGyIAtat6unj9mXZAMy1Gej3p8wHyG2dg6dCFzrCThGb5BTrzyV
	 r33sKXazW6hiGSdF1uE6si/q7RIGEsHx1aRuSvet6N0ihYA0pHt6e+75vrLg43vudfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ng6G3Gf9;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93F6606A332
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93F6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ng6G3Gf9
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso304682137.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531644; x=1798136444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MSoRrERiE+hr3vXCHQeOr4du9Fi8y4FIAQqPAB2YXC0=;
        b=Ng6G3Gf9oVTqa3ZpvH0KHKOe/Hhen9dT5jaNdNokMH8VcqOg19JDGYGggq2mSyllun
         ZCIR+395Zm2SOJUK0IrdIXljuyTQCNg9MXukY1N3cVA95QMDplb3myVeAF3Q8+mfmMmx
         X+5OPO1qyCwrcFHdQqABbyTuLpzx9JtNfCMW1UtJpCopzWW6Mwe1Fg2guuD51siWkrnT
         IIdRzTDSGxcGMeusZ3hD1aDFNYxllErMuHbHFEtnGtyg1RYHw3Wz7sFkCBujfHGvJomt
         B2aSzQE5rU+Ri8ECa3PLTcMRHXRwVPbgCmhnF+Xv6EJRg+sh321OWANdN4uNJB4VKBOB
         rQmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531644; x=1798136444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MSoRrERiE+hr3vXCHQeOr4du9Fi8y4FIAQqPAB2YXC0=;
        b=tgBhXX7KTVLua5BDUtX6osZJOKllqTw88LN/+tXDlXcNXpFcon5WhIKdBaSn/ieB2V
         42nfiCCYvr7P6Dxkl9rSj5PS1B5UPjo2iJFOZV9UczXyvUcwm5v8//91vbb0A+9ucn8P
         3gOP7eP1Z7L4LzLqDpo5rH5GMAFinrQvfMVoCeH2WiqlWaKkG8eymj1X6ABMvxcU7iat
         71LR64qUGiKlEdCWZrkHqqnK15aqKQEquUxG7uWBVQBkLdm6nhcPrAsq6cbMo9DaLrxu
         waMD5orH6HfDXaEwL58SfrBYIUxLxPn8qTnq6rYWyvH55kDzni6k1/8wGcxq3lYvSUNn
         LAoQ==
X-Gm-Message-State: AB4q+uFzyYR3/BlD1LBiM4LCz1CH/4CLBMwEogEfZwM59sBE92/r8omW
	/BH6q9qN5uvH06VQovjBt/2kGA751tct8pZwPraLyDvNWCQvbTsOEqWI8ZQ6Idu6xGQ=
X-Gm-Gg: AZFdTZd3485Wr4fbhPmRwEuxCktiqPJe9jINeTCwb0UYMcmBYeYZm4Fpgu2y4Jr21g/
	SSKCZvuBVE/4pDKExkmT2fAG83CUSumi+CKAl2C334eYtGIjIFHtpjnc6fbpzZ+fHsqk7krdTEd
	lkd6pvO4eTC+RIBMjMcrsAjrhJ8ZgpRuWYBUsqtloP2MZqtM2evBBA9yEXGIGkCScclKA4XA6CN
	d0LL53uo+ZImJABpffT1SRir9LQprZEzibQQeFTmO1EqrSF+1BE6qhmspBwjoCsFZ+RCAShZ5pW
	sLXetsbnedJ0VgRBD8NrTEIk7GciP7SgXHPp20o1CXxgpIBYMGYNpaflWnMncUr69WZBqiJQqqs
	BTxAClEI6wDJwbZkg8eCRTlDEmkpnQ6VImM7unpJyDXe9cNZaHeRe/hPspup7w6tjHenCfyrgH4
	fIcL23aJdNXUawf6yMwSKaIPVQiq6y68Y/khQPi6ic5IXKqR0ECyN1GArq9PIUUSst6DEdbDx0L
	eSeCHrODheQepjaN+VO2FbrijdmOoFVx5g4rokgXY7iOATc2fmbsO0rWMrW7rwWbQi5petecrKb
	rU3gc6x8nFoRMouDAi7Ek1S+4DfuXSe7gYCCgpItJWGDXUUOOlrWN+7iPnQZa1KoV9XX0NkMacT
	w+3ugSdubRa9yor9hBm+OYOoRjaDl7eDT6HwVPZwg1jLpXHi+6/dYHMOKSlYZXkCGJI5/vT97cl
	fw
X-Received: by 2002:a05:6102:f8d:b0:7c3:9464:efaa with SMTP id ada2fe7eead31-7dd6bfe9a4amr1619180137.2.1797531643798;
        Thu, 17 Dec 2026 10:20:43 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm2878295e0c.0.2026.12.17.10.20.43
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:43 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 04/10] doc/functional-gap: Document stopping a bounded scan
Date: Thu, 17 Dec 2026 13:20:27 -0500
Message-ID: <20261217182033.965384-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182033.965384-1-luiz.dentz@gmail.com>
References: <20261217182033.965384-1-luiz.dentz@gmail.com>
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

Describe how to stop discovery on finding a peer before the
scanner exits.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/functional-gap.rst | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/doc/functional-gap.rst b/doc/functional-gap.rst
index 0539d1c71206..e0093001ebe6 100644
--- a/doc/functional-gap.rst
+++ b/doc/functional-gap.rst
@@ -137,6 +137,20 @@ test_gap_discovery
 	3. ``Controller <host0 bdaddr> Discovering: no``.
 	4. ``Device <host1 bdaddr> (public)`` with ``Paired: no``.
 
+test_gap_stop_timed_scan
+------------------------
+
+:Setup: host1 runs ``client/scripts/gap-discoverable.bt``.
+
+:Steps: On host0 run
+	``timeout 15 bluetoothctl --init-script client/scripts/scan-bredr.bt``.
+	As soon as host1 appears, enter ``scan off`` followed by
+	``info <host1 bdaddr>`` in the same client.
+
+:Expected: The scanner reports ``Discovering: yes`` then
+	``Discovering: no`` before the deadline and still reports host1
+	with ``Paired: no``.
+
 test_gap_timed_scan
 -------------------
 
-- 
2.56.1

