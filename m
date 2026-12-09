Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849450;
	b=oKPn2VUco6tpuCuePdX5Dkq3ajuEHY1k1DCcQfoADeNycrSvEp1Jt3+/QWT5uMCg3G0O
	 vSiQgiCF2QgXYArFHlMPtKa2jb9/4xG4/V88pdSWwStvczDLmMre9Yn7XUNA2OFy7ubLw
	 JG2Rs4k/GySISak6FmgYBMzcDAUUMWWfwqOD8nK8HL85dyCKKIKtg18FbdWv7qA6krWzX
	 skMi0QuWxkEzqgryqPihUOwXDdGzc6C8aB2MxVjbtCgCUbcic0KTFcSNcgGHHbI1V393L
	 IMhSjQA9AimLVrM+CfQuVznDkNkxA5/84eikee04o09ZOql1N3oCjqo90XwpZqRZaBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
	b=n+ChZyQHnIgK0mNmUCDlxKGU/tYcFHfzaKsd6V1huGgsq8PsUx2g6ZnTyFoM3zD/Tue0
	 22c6rZZ6cVB6kNhBPIx3mVD4gt5UzXU6fLOAgBgzjdS85wyIuti9gqVUbHNhYPilEJgc/
	 hs9YI07HodiWxntNpa+RZq9NgOGSV87QPk5KaVW/HCbOKO0Pn5SGFlPt443FY6nnfSA0W
	 +qUCLKtju8HS0hWhuheUbl4iA1ouXvJHNtIhKMOodXUPDfSPzD3yTi0vc8Bvf0DAIyVfS
	 NTIA1TFQYf2x5Mlqk19dIqT0lMQpPET9KiDw6njJG1t8VXC1rDYngckNvsXI963f0rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnwqvXUk;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FCC606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnwqvXUk
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9906034086cso363323241.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849448; x=1797454248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
        b=RnwqvXUkkFdOQK8NBv+FO9ildVjEDIxdsv6Q5F07Vld23xlvEwztwWpGC17RJOJnkO
         wBX6rgaLgJEE0rF0te8/LQjPQWweDLkqjEXKuoIZoCCpEPR3Xz50eIlOzT4gcHipnP5B
         Q6pSymls97GTlWtZeyEgw5NeW76sTWdWJhywr+fa+U2DFWar4UdthTR3fUVs7XZPM8fv
         SoN/Jig5SSBo2zxA5xIWSH6mjMFdTKQYghFjVp7qcYZKj4yuvyvWTy3EakTwprQ/jRtj
         qhWGFA7UlXUCzWV9EGiPAUEiDd4smeLZMoZn3QkRWEGNvqfyRaRM+6J+Y5nUff7+7V9A
         2MYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849448; x=1797454248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
        b=cWud3O9+mOB+yAQZl7XMON+osRTuGzUa5aAsh1sok80fENC8CC3VtwaBEHXPRAwkHa
         uyFCV/zaesRB7V/ZZrz2uUtIDI6XcdEoEbTExGZrAUY+WraRU9qVOEVVokqSMwbq9OML
         Hrq1WCiDRtY31GxNXDy6ged4yKcXjth/PPouyuBHBGkDFIWkFrFZ8k8Fsk0iq3sFfIlH
         XeQ/lM/Yms8cBwUDYcUpGhikJ2tvyRXMBN5xQdhoM4ZzA+VU1V1JsAGApLYp2ue5rDTa
         64Y9fGoSZD8yE5yJLydB2tFHZDwOBRJ74NjyvUfZj9OBhzMpALRY3CcRg0b9WhJjDBCk
         lCnQ==
X-Gm-Message-State: AB4q+uEQjLGETz/GIRnGAa15b7qrlid/1FHXoBN8ky+YXSmY1JUiVSBD
	67ZGb4s8Up/yMGPN2YAHmOmhAqwVyqQAHK+HlYErmWTeGURdkhFPIF6Rk3QeKA==
X-Gm-Gg: AZFdTZc8VrLCrYd2G2zQTY7gqN2wgXFeLtPPUR9xYeIUunUK0xGuiMc/GTYbar5X+/C
	ioSF0wdGCSCecO7ioESOzJM2Kr1sCj6HbH3TFlyo7SiYAQU6VGJ9x5iks6FdVmg/PnUOSia6UFV
	sfuRKVRH7h10gWbYjDRVXKTbALwFORVl76736zX2o2lquzzg0PehBmD7Ks2bu8cFLWmvdYCy5SC
	xO4j3dV+c/COn/ShBWGxlAzQCDEvv7zskv5jbu+KGIt13eP+adeipa1Wp94kg1zKUvCGcQ3J9AV
	cilr5qqzydRXUHep4Ud4iNCzmCAMWPvkrYzV8ry9fmb9vUgUz9gcUZVxGLVCi9xzrJUv9z6hMfK
	k7yVpDaA1HbX0jYJ29mO4ohG5vkj7eLdkGxU4bp0xL4kNLWxyEyQ7YQWdWwqLYU4XqYSYbpqRDq
	bo8/W4K3F50+qLDAAL5PHLckiafEhchtOSGAZXzB0fVbnBwN3AMQ3EMgT2WK4oLkewyhjUkBA1e
	Izbatm3mq1OG1vIEQOZhntkUBfWqblDFj1UvHaXEHHAG5JLmrdApJxxPSQTI7N1DSH/CuGb4zX/
	fpU6n7TXnn5LAGVi0kRQ/67G1jHNBWBfJMa7KZael/bm31GGvbubEaGDBHdKwmJeYlWXZvre+od
	HXNWXPplef0xRvS+Q3Sv9nBcJ+xyvCKbsbHAX7hHdTAQufumAU1HLX9U=
X-Received: by 2002:a05:6102:160d:b0:7db:1890:ba6b with SMTP id ada2fe7eead31-7db48f409bcmr1550272137.13.1796849448445;
        Wed, 09 Dec 2026 12:50:48 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.47
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:47 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 01/17] doc/functional-gap: Document GAP test cases
Date: Wed,  9 Dec 2026 15:50:21 -0500
Message-ID: <20261209205037.3312681-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205037.3312681-1-luiz.dentz@gmail.com>
References: <20261209205037.3312681-1-luiz.dentz@gmail.com>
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

Describe the test cases of test/functional/test_gap.py, covering the
identity and power of the adapter, discovery, discoverability, pairing
and RFCOMM transfer, including across an adapter power cycle.

Assisted-by: OpenCode:claude-opus-5.5
---
 Makefile.am            |   1 +
 doc/functional-gap.rst | 257 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 258 insertions(+)
 create mode 100644 doc/functional-gap.rst

diff --git a/Makefile.am b/Makefile.am
index 0a6472d7c75b..e7950b69d3eb 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -503,6 +503,7 @@ EXTRA_DIST += doc/assigned-numbers.rst doc/supported-features.txt \
 				doc/functional-avrcp.rst \
 				doc/functional-bap.rst \
 				doc/functional-bearer.rst \
+				doc/functional-gap.rst \
 				doc/functional-hog.rst \
 				doc/functional-mpris-proxy.rst \
 				doc/functional-obex.rst \
diff --git a/doc/functional-gap.rst b/doc/functional-gap.rst
new file mode 100644
index 000000000000..28ff371adfd3
--- /dev/null
+++ b/doc/functional-gap.rst
@@ -0,0 +1,257 @@
+==============
+functional-gap
+==============
+
+DESCRIPTION
+===========
+
+GAP functional tests, `test/functional/test_gap.py`, driven through
+**bluetoothctl(1)**, covering the identity and power of the controller,
+discovery, discoverability and pairing over BR/EDR, and RFCOMM data
+transfer over a paired link with **rctest(1)**. See
+**functional-testing(7)** for the conventions used here, and
+**test-functional(1)** for how to run the suite.
+
+SETUP
+=====
+
+Up to two hosts, both running **bluetoothd(8)** and `bluetoothctl`,
+started with ``-a auto`` so pairing and service authorization are
+accepted without prompting:
+
+.. code-block::
+
+	+------------------------+                 +------------------------+
+	| host0                  |      BR/EDR     | host1                  |
+	| bluetoothctl -a auto   | --------------> | bluetoothctl -a auto   |
+	| scan-bredr.bt          |                 | gap-discoverable.bt    |
+	| rctest -s              |   RFCOMM ch 23  | rctest -d              |
+	|                        | ==============> |                        |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> data flows towards
+
+`bluetoothctl` is started with ``--init-script`` and one of the
+following scripts from `client/scripts`, which can be used the same way
+to reproduce a test manually:
+
+``client/scripts/gap-identity.bt``
+	Shows the controller and sets its alias with
+	``system-alias bluez-functional``.
+
+``client/scripts/power-on-off.bt``
+	Powers the controller on, then off.
+
+``client/scripts/gap-discoverable.bt``
+	Makes the controller pairable and discoverable.
+
+``client/scripts/gap-discoverable-timeout.bt``
+	Makes the controller discoverable with a 3 seconds
+	``discoverable-timeout``.
+
+``client/scripts/scan-bredr.bt``
+	Starts a BR/EDR discovery.
+
+For example, to pair two hosts manually:
+
+.. code-block::
+
+	host1$ bluetoothctl -a auto --init-script client/scripts/gap-discoverable.bt
+	host0$ bluetoothctl -a auto --init-script client/scripts/scan-bredr.bt
+	[bluetoothctl]> pair <host1 bdaddr>
+
+The RFCOMM tests run **rctest(1)** from `tools` on both hosts once
+paired, on channel 23:
+
+.. code-block::
+
+	host1$ rctest -d -P 23 -b 1024
+	host0$ rctest -s -P 23 -b 1024 -N <frames> <host1 bdaddr>
+
+host1 reports each read with ``Received <n> bytes``, and ``Disconnect``
+once the channel is closed.
+
+TEST CASES
+==========
+
+test_gap_adapter_identity
+-------------------------
+
+:Setup: One host, running `bluetoothctl` with
+	``client/scripts/gap-identity.bt``.
+
+	.. code-block::
+
+		+--------------------------+
+		| host0                    |
+		| bluetoothd, bluetoothctl |
+		+--------------------------+
+
+:Steps:
+	1. ``show``.
+	2. ``system-alias bluez-functional``.
+	3. ``show``.
+
+:Expected:
+	1. ``Controller <bdaddr>``, with the address of the controller of
+	   the host, and a ``Name:`` line.
+	2. ``Changing bluez-functional succeeded`` and
+	   ``Controller <bdaddr> Alias: bluez-functional``.
+	3. ``Alias: bluez-functional``.
+
+:Notes: The commands of a script are run without waiting for the
+	previous ones to complete, so the alias is only shown once its
+	change has been reported.
+
+test_gap_adapter_power
+----------------------
+
+:Setup: As above, with ``client/scripts/power-on-off.bt``.
+
+:Steps:
+	1. ``power on``.
+	2. ``power off``, after which the script quits.
+	3. ``show``, from a new `bluetoothctl`.
+	4. ``power on``, then ``show``.
+
+:Expected:
+	1. ``Changing power on succeeded``.
+	2. ``Changing power off succeeded``.
+	3. ``Powered: no`` and ``PowerState: off``.
+	4. ``Powered: yes`` and ``PowerState: on``.
+
+test_gap_discovery
+------------------
+
+:Setup: Two hosts, as in `SETUP`_, host1 with
+	``client/scripts/gap-discoverable.bt`` and host0 with
+	``client/scripts/scan-bredr.bt``.
+
+:Steps:
+	1. host1 runs its script.
+	2. host0 runs its script.
+	3. host0: ``scan off``.
+	4. host0: ``info <host1 bdaddr>``.
+
+:Expected:
+	1. ``Changing pairable on succeeded`` and
+	   ``Controller <host1 bdaddr> Discoverable: yes``.
+	2. ``Controller <host0 bdaddr> Discovering: yes``, then
+	   ``Device <host1 bdaddr>``.
+	3. ``Controller <host0 bdaddr> Discovering: no``.
+	4. ``Device <host1 bdaddr> (public)`` with ``Paired: no``.
+
+test_gap_discoverable_timeout
+-----------------------------
+
+:Setup: As above, with ``client/scripts/gap-discoverable-timeout.bt``
+	on host1.
+
+:Steps:
+	1. host1 runs its script.
+	2. host0 runs its script and finds host1, then ``scan off``.
+	3. Wait for the timeout of host1 to expire.
+	4. host0: ``remove <host1 bdaddr>``, then ``scan bredr`` for 5
+	   seconds.
+
+:Expected:
+	1. ``Changing discoverable-timeout 3 succeeded`` and
+	   ``Controller <host1 bdaddr> Discoverable: yes``.
+	2. ``Device <host1 bdaddr>`` on host0.
+	3. ``Controller <host1 bdaddr> Discoverable: no`` within 10
+	   seconds.
+	4. ``Device has been removed``, and host1 is not reported again:
+	   ``info <host1 bdaddr>`` reports
+	   ``Device <host1 bdaddr> not available``.
+
+:Notes: Expected to fail with kernels which, once the timeout expires,
+	clear the discoverable setting without disabling Inquiry Scan on
+	the controller, as host1 is then still found.
+
+test_gap_discoverable_power_cycle
+---------------------------------
+
+:Setup: As for test_gap_discovery.
+
+:Steps:
+	1. Both hosts run their scripts, and host0 finds host1, then
+	   ``scan off`` and ``remove <host1 bdaddr>``.
+	2. host1: ``power off``.
+	3. host0: ``scan bredr`` for 5 seconds, then ``scan off``.
+	4. host1: ``power on`` and ``discoverable on``.
+	5. host0: ``scan bredr``.
+
+:Expected:
+	1. ``Device <host1 bdaddr>`` on host0.
+	2. ``Controller <host1 bdaddr> Powered: no``.
+	3. host1 is not reported while it is powered off:
+	   ``info <host1 bdaddr>`` reports
+	   ``Device <host1 bdaddr> not available``.
+	4. ``Controller <host1 bdaddr> Powered: yes`` and
+	   ``Discoverable: yes``.
+	5. ``Device <host1 bdaddr>`` on host0.
+
+:Notes: Turning the controller off is done with ``power off``, i.e.
+	through the mgmt interface rather than **rfkill(8)**, as the
+	emulated controllers cannot be blocked.
+
+test_gap_pair_remove
+--------------------
+
+:Setup: As for test_gap_discovery.
+
+:Steps:
+	1. Both hosts run their scripts, and host0 finds host1.
+	2. host0: ``pair <host1 bdaddr>``.
+	3. host0: ``info <host1 bdaddr>``; host1: ``info <host0 bdaddr>``.
+	4. host0: ``remove <host1 bdaddr>``.
+
+:Expected:
+	1. ``Device <host1 bdaddr>`` on host0.
+	2. ``Pairing successful`` on host0, the passkey being confirmed by
+	   the ``auto`` agent of both hosts.
+	3. ``Paired: yes`` and ``Bonded: yes`` on host0, and ``Paired: yes``
+	   on host1.
+	4. ``Device has been removed`` and ``[DEL] Device <host1 bdaddr>``
+	   on host0.
+
+test_gap_rfcomm_transfer
+------------------------
+
+:Setup: As above, with the hosts paired as in test_gap_pair_remove.
+
+:Steps:
+	1. host1: ``rctest -d -P 23 -b 1024``.
+	2. host0: ``rctest -s -P 23 -b 1024 -N 128 <host1 bdaddr>``,
+	   sending 128 KiB.
+
+:Expected:
+	1. host0 reports ``Connected`` and ``Done``.
+	2. host1 reports ``Received <n> bytes`` adding up to 128 KiB, then
+	   ``Disconnect``.
+
+test_gap_rfcomm_power_cycle
+---------------------------
+
+:Setup: As above, with the hosts paired.
+
+:Steps:
+	1. host1: ``rctest -d -P 23 -b 1024``.
+	2. host0: ``rctest -n -P 23 <host1 bdaddr>``, keeping the channel
+	   open without sending, then ``info <host1 bdaddr>``.
+	3. host0: ``power off`` in `bluetoothctl`.
+	4. host0: ``power on``, then ``info <host1 bdaddr>``.
+	5. host0: ``rctest -s -P 23 -b 1024 -N 16 <host1 bdaddr>``,
+	   sending 16 KiB.
+
+:Expected:
+	1. ``Connected: yes`` for host1.
+	2. ``Controller <host0 bdaddr> Powered: no``, the `rctest` of
+	   host0 exits as the channel is closed, host1 reports
+	   ``Disconnect`` and ``Device <host0 bdaddr> Connected: no``.
+	3. ``Paired: yes`` for host1.
+	4. host1 reports ``Received <n> bytes`` adding up to 16 KiB, then
+	   ``Disconnect``.
+
+:Notes: As for test_gap_discoverable_power_cycle, the controller is
+	turned off with ``power off`` rather than **rfkill(8)**.
-- 
2.56.1

