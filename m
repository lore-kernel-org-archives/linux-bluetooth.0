Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937120;
	b=wxZaL6z1RFPbTpcPVK97R7mwU3zB42dawCO601F40Ip0Pc9s0X14V4GV5TprLspvOAV4
	 tUqK/xqPSvTD4ZvexV3KLXMkI2tI69JRkyLMW02+slCzPTR2/Zf4zzJJE39Uuk21friAI
	 tHWxz7tes5Vd2iJICJdFOuOSxO/pBdd11FKNO7j6hqoXO9LZBq836gsahdRgSJ8ipQXr3
	 k7lUSv4JFSj7M4rOJil5vmp8EIm040q6brL7UqbaN9ZipqcW1qwA4n5dbpxvozPlVWTKz
	 ofDzaepM1hL0+Ye94xiMM2P1l6Hqp2LrrZ4RaZn36cpGLNTsZ3uC+eS1H+42YYB7IUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
	b=uR8b+ODlnQknTyb+CfZ5FMd8KLumWwyFmgqq1qgphfdlIJ155GGKFlagR+8tkJi1DEwz
	 ykHtsAxalkQ0dAVf8tGajR0rNNoQzw6KxJWgxQWPcMO3gssaz95VI8g3ROGM/uu0JhHeK
	 o8r7W1JEQnSIE9nUKpRzI0d5NHGQGXsXNsbsKlBb5IR3OEpJ023tdXvgIk92iNCrI06W/
	 PFPaVoCQhnY8qryCRqTwphHBmJ9HWgRGDMQrW1Kmv8e+GurYnsUuCbAzhOBByPwgTRB16
	 dtPUs+m6+SMj100DYNhXBp0w4hYjuhBqplvYsJOVGwqNL4+g3XPM6Yfcy1nhmTyeSAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kABc0ucj;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE26606A330
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE26606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kABc0ucj
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99edbaa94b1so57166241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937119; x=1797541919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
        b=kABc0ucjOgmDgotu1FvVuX7wpE6RXEFBCRHxCOvF+eI8a+mRoctu+00obD6c1VhS2o
         lr50MX7PhckQUj46DyOiN43SUR0TL6hGdDsGfZvqN3bl4o5b7yFflrKOR/UlXYMzmd/w
         pQRkWCrqIhqXp7KbwJYkA2i7zse1SpekU8+7AlVY+sEO6caa45qPYIjc9uB7ZyEE4B37
         gu76klXWamVcPkQhZpgg32lcyLpeGbJ0y0IH8bxGFiD1d2uy2UU8u/w8Cw/XIrPLT8Oj
         89LJPDJfliGBb8AP4eWNYMux5w/9R2Dm5zV99JKi1iv6SsiwcwrdGiuocGExgrz5zxYW
         QL4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937119; x=1797541919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
        b=Uxp1W9QQ1CXhoo+PgVdSqoi2sWkOdl++qg49QccRQjRYgadO7eJ4m55VEAJngNalCM
         aRQW6rvUQgDEU90DnmmQORaBBUlbafMp5w12xUx52x670jVZHxjtgRgSMurr+CVTaiVq
         w5r/Icq/DT/U01c5hxNBUEZvNvyB9f4RDDmVRu+OxP3P1L3BUsv1nBX8wps76pxwMw1m
         P+VYyLRQ3hSFXDj7SsHAPgpRq7V4TQ6L2dlpqOj43B0mU0MD0TAkQyPC45wJw78z/QoZ
         eXMpMdQpIBXLU79LxAgsn8SiYqQyIt6UppVnBHj5SCmzLAPoxTFCEiWDVrHQQn/tpqjy
         TEqw==
X-Gm-Message-State: AB4q+uHOjH+FPfslNuDCkM0s25P2zlel2NiwtfYZCIIyn6sFw+lCrpCJ
	JPGfl9wTrBAZ0u4JBU4iIkPOwhTcdMnftsIuMX5HYtf2P/SuyiUvTeEU87WlmCPb
X-Gm-Gg: AZFdTZfLtHankTmyf8Ax5DoY92okw7HvAaMDJp0/VIyUDiWDm4/R2cOhYurbrvMRJqv
	LzErP2Sbd821A9yJsKNy+Ev9jk10u62jBXQdzl/j96VMVMdByalDUDSlfDcu5Ku6o9E4m0hcdOr
	0mwYdcZMfm8CZcOmDajnRfqc0GEjFIQXCvS0HyJkDz0RyhQekrtZM2ImTRBjGiFW+fYbu673fKj
	wtSK8iL7d97TVmQEQFkK3jufIbyzj7WW9e/4A6XhnS4yrQLJnQ0ZTvW+8sXXxsePuy56Y7MA2h2
	rHqJIvzusmwV3PW999LsYFaX4C8FjQPP6DyeF5/cfijc8C1UOBxggG6g+GL4+WGRiB0WATobBFH
	PTkvsW+slK7PGyAaNPenvQyOfSgMorGlr/gzSeshK3EDLBy4WIFWhkFfkGEfFkScCF5KpcCWv3q
	v+B6g+1WKH/WVbSJQOaRmv8Lo6Se3RfnpLNeX4ndo9J/Giod6+LyxMktMDxjuWBQb2jyAd8BDCb
	UwYbyzPkrzsjL2omvWPZga01NdSl8aOoa7qZJdkIsuhqyFzXtMjVqfSd1rjo6gWnc4OhUOONMBE
	Pd7h6S0do8sDP+FWrSugFSVslu1iJ+897d+aJpBEivteXsTQObJ+dQZU/FiTeePZIFm4pqCtJej
	aGM+C9O0tfj2bn4xxpSUFZgGCj6+RBFsQova1TQjeiL5lsWXLUMHsOI8=
X-Received: by 2002:a05:6122:3126:b0:5f0:26ea:1391 with SMTP id 71dfb90a1353d-5f0676691edmr660011e0c.18.1796937119038;
        Thu, 10 Dec 2026 13:11:59 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.11.58
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:11:58 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 01/39] doc/functional-gap: Document GAP test cases
Date: Thu, 10 Dec 2026 16:11:09 -0500
Message-ID: <20261210211148.3821870-2-luiz.dentz@gmail.com>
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

