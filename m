Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269590;
	b=WZXYqqpweWSNtc0No4zHuXqxMNFUo01SkZ1Nfye0YpMtni2TM+keQmWyXm5EIbITyXOD
	 rg2RYO6jU8izIqsXHsx2WBiGbC5BhjRiRQTK/QJlIicxNcczbfWr+60gUdnff9oCytSz5
	 3BDit16+LY6JAlqC2iFl746KdZG+wEcihOKoFlEvu1oZEIxD1NqYEdfLmq5K87x3FDQ3r
	 1q8eGBrDQJpZccj5uUlJ3P7Q+dyaNCv+CgYALmgHETJIHwS4A6WUJk0CE6WQRDUcuradA
	 LoHXx/YZXtH/bixH9MAa58nasZtijcjUrgritX/oNT5b5286cMl3RRiTjlBKXtTQmYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
	b=b/kH5jJUIyqyzpzs00EpGHix+Y6I0DzGZjM0T4BIPLn75TvHIiCt6jb5jFXmKhKhGwe4
	 AYgM3nUaGfwYkMakIKpNRA15LdKdkayazUs+2jIgI4ePHuQdsEa2dLk6LaIb54DVpS89z
	 q0wnkSDpbW2bIsHJ6iWLKjXqum/5iM+Dg9vPKjN5UD/i1HJDSHtBD+2HEXGc/us7m1Dd5
	 PktgzPNaTMIG2gYtNxNOgXSICMVQvDOoWq9RH9MXfLhIaYte9UsFU6keFkbZErG+AOfLG
	 StTC05a821b0SnnWwFaml929Lh9R3Thlv4c8iI2SwA0GqaBaUHyey3MNDczh69uT3eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCSUpP6Q;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A738606A699
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A738606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCSUpP6Q
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7db2122e74dso2256195137.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269589; x=1797874389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
        b=xCSUpP6QdyiBkBec2GTpzFGHuIAoELXqelpmqYjzHn7T48S5Mzngxc/YA5pudAuTAB
         czrL7OJCDQPhEVqOBXizyyiFrmemnPpkmoS7GVIXfyuFF8tgWLj6AIyqkaPtOFdkp/cl
         zhItBMa1BwbEY/lzdeBmmaIxfuuclxjj9opR6ZDt556Ee6MMXLsyiw0EUWbQLRzn4CA6
         A6I6N/0thmCJZmhicFNKBov4I+dOj3pXr+jOOubbLD5rv5bknzE31wTKLMUHjBsjMT2g
         QIVI5HQuZRmSzEhaSy3JdNBR7ScCANzJyNHnjkbmin8QfffO0wizAzDhtHyE1lTl2Nre
         xtmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269589; x=1797874389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
        b=H1ag+Wi5E4+FTv2wUyOFQhbuyMO8edC3kfuz+Tvlzvd6uln8yiwDK1Ly0zpgj2MpB2
         MnLF2LVOiDr+6saip3qAuYt4N4AFDISmgUoU9Jx+eYFcH8qTms8+ubWiC4AQT3IAYnWK
         0v/ENz818NZ1r0o9ArN1VxJ6OlGfqmdUvScm9gKUNhGVMpwpyTRnkcIP3uRbWiwws4Yq
         s4wi901Bbyu8oxNcCuwwRMWoEdug/eEDoJtXoW5tF9PnougYY0Gjebkuj9vll9G9rPkF
         B8E242w3dKvRsXdag4mmHbkDuHFMpAnKq3bQxzIs1F/figUw0KlTsqVvl2/2wZ06xxN2
         ZUrA==
X-Gm-Message-State: AB4q+uHqbKObF2KZWI93Fq6wkzzqARLlU+XDom58zTk/9KyZ/baY89ga
	V5nJSktMYbbq2OSXKm31COHYlkZExl/aRzMel6E2/Uk65R01T01+z5NJ1CuzfPVn
X-Gm-Gg: AZFdTZfDYIteCu3DO8dfCJTOMuPXGochTUUOpSvlQ8ePbe61e61HRVXhsZLSJESRfBU
	eu312FQuTwkEk1WGVb44iYUIcIF8F4VERk801oibKTxCmwhG0oRFo8ZcieCutaC9nos5waKDbeL
	i0/nB2IFZFr819U+Jtt+w1rdTi3dftRrxK2ZcWJHaFnScpNUwpLMRmJMS/H8rw/Bsbs1JSVNoCl
	7yXvs2tp3rEZXLJPaoUDBLWslk0GPt6vsna8uPyXc7vvVoDiFaJeCJ9hMRS4SBr+n4vdkPtIusD
	ref3EzEj7Yradxnz2iFkqXE1dkiBS0eqb3kyhwlUb3gYF1KB1jpCyw+xCvhfdf4TZKV4A7B9gKf
	P8Q/D10uuvlAziUwFkmFObHPfVg2xGZgDP0aDh3H69AsG91fv4zBy/Z4SKEJT7EMN6UQx4KKP5t
	MkUzyfvyvHHS32OsRUGDuNhMPn/t2OSJMaumgbCCh97CIrPcdFdODhA11d6rHhTWby/rgFmdw5P
	pL4NQ9ie6cKvy3K51Jpgy875BQmXWXYwlL97Z1dqAa/SuLnKAdcsNLDSXlHbxvj3Q9b6KgDpFEz
	6QMm3Mmk8RSxSWIT2RobwkipczxsTzhJleqraS6DqZC7fyIEdOAT/QYd1l/JDLKhVy9HZ0oqyIG
	Q4+2kXtNwfnnYl+muuZtG4iABx4yqbjyrcGk33rjC289G1hRTVr0xTkg=
X-Received: by 2002:a05:6102:cd1:b0:7db:1b97:24b7 with SMTP id ada2fe7eead31-7db88dc982cmr4504755137.36.1797269588624;
        Mon, 14 Dec 2026 09:33:08 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.08
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:08 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 04/39] doc/functional-hog: Document mouse and discovery test cases
Date: Mon, 14 Dec 2026 12:32:19 -0500
Message-ID: <20261214173255.1070867-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

Describe a HoG mouse sending input reports, and keyboard reports
received while the HID host is scanning for another device.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-hog.rst | 67 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/doc/functional-hog.rst b/doc/functional-hog.rst
index 5980f32575ad..fd5bf2ecfa81 100644
--- a/doc/functional-hog.rst
+++ b/doc/functional-hog.rst
@@ -203,3 +203,70 @@ test_hog[sci]
 	BR/EDR/LE 6.2 controller. With a kernel which only issues it as
 	central the test is marked as expected to fail, as the connection
 	rate is never changed.
+
+test_hog_mouse
+--------------
+
+:Setup: As above, with ``client/scripts/hog-mouse.bt`` on host1, which
+	registers the same HID Service as ``client/scripts/hog-device.bt``
+	but acting as a mouse:
+
+	- Report Map (0x2A4B): mouse with Report ID 1, i.e. 3 buttons and
+	  relative X, Y and wheel, 8 bits each.
+	- Report (0x2A4D), with a Report Reference descriptor (0x2908)
+	  ``01 01``, i.e. Report ID 1, Input Report.
+	- Advertising data with the HIDS UUID and the mouse appearance
+	  (0x03C2).
+
+:Steps: As steps 1 to 6 of test_hog[no-sci], then:
+
+	7. host1: ``gatt.select-attribute local
+	   /org/bluez/app/service0/chrc2``, then for each report
+	   ``gatt.write "<report>"``: ``00 10 00 00`` (move right),
+	   ``00 00 10 00`` (move down), ``01 00 00 00`` (left button
+	   pressed), ``00 00 00 00`` (released) and ``00 00 00 01``
+	   (wheel up).
+
+:Expected: As for test_hog[no-sci], except the appearance of host1 is
+	reported as mouse, then each report is notified to host0, in
+	order.
+
+test_hog_discovery
+------------------
+
+:Setup: Three hosts, as above, with a third host only advertising:
+
+	.. code-block::
+
+		+--------------------+       LE        +--------------------+
+		| host0              | --------------> | host1              |
+		| HID host           | <============== | hog-device.bt      |
+		| bluetoothctl       |                 | bluetoothctl       |
+		+--------------------+                 +--------------------+
+		          |
+		          |   LE scan     +--------------------+
+		          +-------------> | host2              |
+		                          | bluetoothctl       |
+		                          | advertise-         |
+		                          |  peripheral.bt     |
+		                          +--------------------+
+
+:Steps:
+	1. host0 pairs with host1 and enables the notifications of the
+	   Report, as in steps 1 to 6 of test_hog[no-sci].
+	2. host2: start `bluetoothctl` with
+	   ``client/scripts/advertise-peripheral.bt``.
+	3. host0: ``scan on``.
+	4. While host0 is scanning, host1 notifies the keyboard reports of
+	   test_hog[no-sci].
+	5. host0: ``scan off``.
+
+:Expected:
+	1. ``Device <host2 bdaddr>`` is reported on host0.
+	2. Each report is notified to host0, in order, while it is
+	   scanning.
+	3. host1 is still connected to host0 once scanning stops.
+
+:Notes: Checks discovery and HID traffic run at the same time, without
+	the connection to the HID device being dropped or its reports
+	lost.
-- 
2.56.1

