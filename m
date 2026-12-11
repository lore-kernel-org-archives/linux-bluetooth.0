Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005878;
	b=XErvnOw20cBDPMrWcIwwePtwBpiZLoAwhRk+pU0W3pASbRUnCtRG3KxunTzLl+O2Kyok
	 z3lJ/6695UCwS3CzJqHCvF70cN158KgEbYgi1QEppSslzVN4cohoYilbc4jXjxA+xkyGJ
	 WIW0qU9rxFdvIX7IAVD73H2MVRrwJDLalzQwBiJ7GEodJ4jplwvf6tiySEhT+WCUOBDrR
	 pCjdwo9x11qebw3ehdlm5z07ogK957fJnFWrhDLgoonzC6a0YQ27DiO10iBwXuqkh1cG4
	 f/ZvGNfK5mrT6Y4qi1kZhEumSCM2XMRTT/5dki74fcrBHB2Nm1cx9fQWid/TAsPurHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
	b=ySIzTF70lxK+fSKfpePw1LxwjpmEzqZq0R78L01uC76jckIt+Q76B9tkbEREbLBmEE/S
	 KU3S0U0263Kyj555LIiK1Tk+hwaZI9ywuSTpwnfA3jc6Bzp+JGC+YEuSK54GVqk+FiVUa
	 dTNTl0csoITVooEkvqoGKV/BQHRE6hUzAqLzOZtJ6zAoHZTvMDCTfo4Pw7ooLsUT0x7iO
	 8GowdmrqdFhZf2vmOvqi3ca3EZSwXVhua3ROfEosuf+CnhVGMzFNzFeHvcwejR9fzQOKC
	 faEIsM6W2d2neSfMpjR1aD2oAiOkxQkQOtpR72mW2oCWZcaiq8AgU1fYhn9DUF+gczA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsELr4vr;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF07606A69B
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF07606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsELr4vr
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso392210137.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005877; x=1797610677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
        b=tsELr4vrMioad0KYArlgRk4xMe6Yx9zazK3uThiFjvcxfoLDjyBEq+wyTAhISsqN38
         MnjAIUB2FlNzldqoOAyzj9bJrMmWh1aHG0gHPQhG53r062bHeMbRcrPGdItc0cYqAMpe
         QHgmsAXAESSBbTMrJJKuSgNwJ6tc1OV4IhvzOkj9GvCGgTueZhVOe+0GxtzG4+NaYdWT
         DJdh8cbh13dD60zIuE5m5fJOtU2I8MOiqkwqm7aZtBO5WDd4lFmPKDg9wxT3Jv28CP5v
         NnNOKAhQUIAssVK2nGl40+5bwAvePykKTF68ak/o0WXZKl18088A1NJ5xWLSsDOR0FA3
         4izQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005877; x=1797610677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
        b=phDo51GaogqSUOvCTKJnxR+IJfNePzk+PLnYXWD6xGT3+i7pWtVoFEpcNcMneBVFKy
         pnzqA3sa6M1t/wp5oCiVhoyMdX0bHF/r0nVivNdu5qmCuYmXJB7yzndld5TeHFKBRtc1
         Tn1y9c3naM9wkhN24bYITPTxLWZ191zbDBzqx2zCE6SxKiup5tcqi2f0MMj3lBYFiz7n
         5ajn4De3Gv6z38MAFtdObzvdDLYOA1B81qs7sButhONP6UPqkkuoqUZEHJZIxYRkTn0g
         i126GUGXjIt6+LgnlN07olLseL8uXZKBlEoIKvg+FEHE+OdsP3RznSJ9vsB/TPX5em8s
         sb8A==
X-Gm-Message-State: AB4q+uGwfvEyb2CLNbeqFyikBS/fdE3VXFv7w3k83e6ybAgAIGBMS/Q7
	8WLY3mVDMP6ltOsvvEnx1qNLxA3g+G7Jq4v1beHS2NbhVIhSbwkcHGHn8e3mmesX
X-Gm-Gg: AZFdTZf89GYI7tHFhlKONvT/hhIKfmzUGT8xDdkI6UBr4YmFZHM06DsPxV3uPIs60X+
	VPb91JstipVSHrV+nvlYL1xMJ0C4SRK9qeJoz0ZysK69MFVcMEBPT6q+22zVrrJoG0VJ194MRwd
	LrGznnzOGuzRJgiiPRwennDFEkh0tgj8EvXds59p996/3hWrlTUOr74IGsPkFD+PHFkYZAUbmYN
	i1fmCnZobhuDOdMKqE5O8ut4F77LHx2QyKGayy2w5CM1iuBaXsa05xWb7N2X+xw7zLOYpCZfvZH
	WWt3OtjbCSr8J2slZzFcOiqnnoE+KVM1xEMCY6HDNN/omFy/sCnyXNBAHJfRQjKTzivcBv61drO
	nMIdYCWYJf4TXQfbFFcMyb8wB8+HDxUmwcrgqwusb/zA84pAh/EozSfqw9uFNl22+GDbxALUGWx
	+fgKjE8+jXBu7lahg+zhq/kN65ILLB3IkGC00TnT1YhZwRuKoch61Yoa89cyS6i6Xy6z6vssYQU
	aI8EZNZ3sBHK7MQqkzP2IVA+qE+uMT711c495UmbQp0Z7DwNjUgY5Yp6MYHuaWdv2VUoti4wcRk
	3AH3yqciyWeqQe6jFrVmfOuGBOIDLk0XNfd/QeHeXy9WULCGLoljk232OlfXwTxZuxP0rHBSV6L
	lbtohDzkOFMqjyQxgpQ6A6nitzWKEA3KXLAzTXHU0yPdohAIhxU8OJjg=
X-Received: by 2002:a05:6102:5090:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7db733940e5mr2482863137.30.1797005877063;
        Fri, 11 Dec 2026 08:17:57 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.17.56
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:56 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 05/39] doc/functional-bap: Document discovery and disconnection test cases
Date: Fri, 11 Dec 2026 11:17:09 -0500
Message-ID: <20261211161743.4125097-6-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

Describe discovering an acceptor and its audio services, the link
dropped by either side and reconnected without pairing again, and one
member of a coordinated set disconnecting and coming back.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 78 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 133ca07daf0f..ca00b41ea290 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -157,6 +157,61 @@ test_bap_unicast_reconfigure_metadata[empty|media]
 	streams; it does not exercise microphone streams or simultaneous
 	playback and capture.
 
+test_bap_unicast_discover
+-------------------------
+
+:Setup: As above, before pairing.
+
+:Steps:
+	1. Start `bluetoothctl` with the scripts on both hosts.
+	2. Acceptor: ``advertise on``.
+	3. Initiator: ``scan on``, then ``info <acceptor bdaddr>`` once
+	   the acceptor is found.
+	4. Initiator: ``pair <acceptor bdaddr>``, then
+	   ``info <acceptor bdaddr>`` once the services are resolved.
+
+:Expected:
+	1. ``Device <acceptor bdaddr>`` is reported on the initiator, and
+	   ``info`` reports it neither paired nor connected.
+	2. ``Pairing successful`` and ``ServicesResolved: yes``, then
+	   ``info`` reports ``Bonded: yes`` and lists Published Audio
+	   Capabilities (``00001850-0000-1000-8000-00805f9b34fb``) and
+	   Audio Stream Control (``0000184e-0000-1000-8000-00805f9b34fb``)
+	   in the UUIDs.
+
+test_bap_unicast_disconnect_acceptor
+------------------------------------
+
+:Setup: As above, with the transports already created.
+
+:Steps:
+	1. Acceptor: ``disconnect <initiator bdaddr>``.
+	2. Initiator: ``connect <acceptor bdaddr>``, the acceptor still
+	   advertising.
+
+:Expected:
+	1. ``Connected: no`` is reported on both hosts, and the
+	   transports are removed on both of them.
+	2. ``Connection successful`` on the initiator, the acceptor is
+	   still bonded, and one transport per location is created again on
+	   both hosts, without pairing again.
+
+:Notes: The disconnection is initiated by the acceptor, as when a
+	headset is turned off or moves out of range, unlike the release of
+	the streams by the initiator covered by the tests above.
+
+test_bap_unicast_disconnect_initiator
+-------------------------------------
+
+:Setup: As above, with the transports already created.
+
+:Steps:
+	1. Initiator: ``disconnect <acceptor bdaddr>``.
+	2. Initiator: ``connect <acceptor bdaddr>``, the acceptor still
+	   advertising.
+
+:Expected: As for test_bap_unicast_disconnect_acceptor.
+
 DUPLEX UNICAST
 ==============
 
@@ -805,6 +860,29 @@ test_bap_unicast_set_transport_acquire
 	transports of both members have to be acquired: acquiring only
 	one leaves the group incomplete and no CIS is created at all.
 
+test_bap_unicast_set_disconnect
+-------------------------------
+
+:Setup: As above, with the transports already created.
+
+:Steps:
+	1. Right member: ``disconnect <initiator bdaddr>``.
+	2. Initiator: ``transport.list``.
+	3. Initiator: ``connect <right member bdaddr>``, the right member
+	   still advertising.
+
+:Expected:
+	1. ``Connected: no`` is reported on the initiator for the right
+	   member only, and its transport is removed.
+	2. The transport of the left member is still listed.
+	3. ``Connection successful``, its transport is created again, and
+	   ``info <right member bdaddr>`` still reports it as part of the
+	   set with ``Sets.Key``.
+
+:Notes: Checks a member of a coordinated set can leave and come back
+	without the rest of the set being affected, as when one earbud is
+	put back in its case.
+
 TRUE WIRELESS BROADCAST ASSISTANT
 =================================
 
-- 
2.56.1

