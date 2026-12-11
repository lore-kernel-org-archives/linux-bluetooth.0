Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005875;
	b=HVbUcK+O8N/7UnEcx789hmiMY0xSaLimv+89FdosIULtc97QfyCimlHm+kTLJIqA1xbZ
	 Ok9FFLt2TLCKF5KUb28aBd0AFgRxdTGWv4SiDxT0+/aPXHteWQ4s0Za9jCEiy2Yx6qP0+
	 Vm6hNTaD1kDhFU0aoxyOfYxRnHfOFmysNtjehhIXUQmnUawzmMvrMGq0jCqLE5Hb2vScJ
	 Fp9XgDwsb+uiuEu6oIFGQ6YtypIe7INtUV/yJN9+Q8tyby8GU9NmTNao68pKlp8fQlhyW
	 noCn9SI4QhCdrcp1EkIPNzz+Ol+z0X3BGGBhgh589MDiZ8T1JvOH33HqpxCqfZQ9ARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
	b=Q0zC8aT+mMcIAsmPDdVPpg+Ebm9QRUGX6xafqAc71uSr1ZZWGGCPx5GBXZDXurAYKO+J
	 RsvaGrT15WtNoEXYV/mG9V7Na2xWaYNFNPUVDKZTe7YaRxStcPr1We622Xa8A7p5j0vBX
	 a594K+pSqRw4I2PRC0C78JYMHe8huMoVZcdmPCUzicJ8n4tzpf2500WFSttT3rpwKXbfF
	 cnIGtAZ29qCBWgGyoj/hnxpGz9tgbWhvSgnTCW/UMdAT9fnQZUSDmze4kil+m5bQYCVxG
	 SAZ0k4Uhv6AhzquyeZWxGpG9jNRgl5CGEnTHyIrEa0qJqGqWVbYTMtz4+z4d/QIrnSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ0qWDhI;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612A4606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ0qWDhI
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso675804241.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005874; x=1797610674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
        b=MJ0qWDhIxTcW38pMlR3ElOlDDiF+GbNlXRU+xSEF0ft598R3Ek3O3gbvbj8pEMeCCJ
         Dnbh6pI/NQTm1Gl3O8lfArbmbC7allIuHFE6bIigffVe1712KZbqx8uRA27YS68NnOJx
         KuixtCnhfZwvSWz71p5h9aW0wbSEHuQo6WT8YenIzNnJi5C3VE4fXkkwaRCRTUueHdB2
         YEbp7C2dQJg+cDKl9Hw71KLXIODJfFcl3uTa68QaBKOAn6AvtCp55QsEUN125mt8tIVI
         LXgvld4ZzzU0fTUPhof3tgnNj0/sin55Id83DkSWDi1/gLw5xP7nmBOT+t1TP50yn5nD
         H/1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005874; x=1797610674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
        b=H3gke3gzyAXLKvqe/gff3ZwKN5+9eH8Zp36jW4DpA+B6N7LIyxHUqptw1K8OVOeMip
         Ym7PAnKsCNDz8E8AY7vt/6pgNLNyUrGexlp7xADGV/JWk0jLk8NhHjI3OOxlN5yZMv7g
         xewbF76VQamOzJMn5d03f7jmDBdGT8UwKjIedtd+q8mH/qZlgd80S+9f3SDTHS0pF3lB
         AQoCeRf5CPKDtalkN463CII/pHSi6hbPdBOm62hOU5BVanPFCgKJjxOnRsTLstHbxina
         n3eYgNkFFjF/6gpYgBtzvwZl0mav7mm/E0rM6iginqkz2VYo7KlPLEiz07Or/rhNi6lB
         uO+Q==
X-Gm-Message-State: AB4q+uHWC9F0jsYAhSqBxfGKwl4H3VkT0GJ6jBlG44VtG0DTmuoBRc0L
	3/Pf/jN6JjzDRt9x3GVLg4BCqUbRWtl0Ri5hHPar2dsX8h2CD9+O0FpAX1gXEwBk
X-Gm-Gg: AZFdTZfmUQRmAnxlLkmTIqaZj9A/eYfG6O4jXWvorhk2ipX6HrHSV3vLhg5Jgw0GM41
	CBboBx7D5EX3EsRw0OioqCrvnVpIBM8S/fdXrcZdrTtgm9BRoUeEKL9A6oB5eIQEM5p3CS35ckG
	ifd8EhNnbcSRr7dejUbRpamcURPk3jStlWW4kEzxcZsjB4USQwNp7leZG/5vZUNhQYH5wk+Zybs
	oXH6mPzYkqP6sIONVVjQ5lsUx47BsToEEO5FFNsczoUN1xSnycN3UHZ7rGB90PdwgPuOafzh3Rs
	ruAFIYL22czrk6fZynsHWdAfLeah9CreFqpIkzdYBr8VD8vPevqCFMGJ5oaCE/CSnWM5h5pCOQl
	qjIBLuoz1JxYokJC1PFg+OmQ99lcfbjLsm7yUOhsHkK5DcpGi+U4w6t7OpsmJ/C2s7YEM4a92mG
	PIdJ2m/hz9opsvkq/cagS16l7sk7mFJn5DRPMovCgYsr9YI8BoLs5JSL6059JhWCshK/2YkCXHZ
	i+DXZxhz6/y+rMlTDAHkQ55yIDTD8S7VO2Nr/i5tL8XmKWEoAvUg4F4bPSQOqcm9Ws6gQdvSdui
	VhTxY5e2MfNJZ4BX3yq/3/W2BhoL/TrhOvZ8kEG6flVwZMBu/lW42F7CnpAKPyUnfxLFWWuLj4F
	PbQ2VgnmVZ21AQs9mLx/Wu0inrVwDQcRWcrmDobgA6FSVtOOQVJkaiAQ=
X-Received: by 2002:a05:6102:e12:b0:7d0:6cf3:d8f0 with SMTP id ada2fe7eead31-7db7325801emr2517142137.18.1797005874037;
        Fri, 11 Dec 2026 08:17:54 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.17.53
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:53 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 01/39] doc/functional-gap: Document GAP test cases
Date: Fri, 11 Dec 2026 11:17:05 -0500
Message-ID: <20261211161743.4125097-2-luiz.dentz@gmail.com>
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

