Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921416;
	b=L+YdEM+VWvdfeYk/28HI3s/tnDzTQ/tWvlGf1jThfJpGdUUY62vlLuaHTsEftQs1T+0m
	 wG1Ej90O9JeMiDeV4fibbEgqPNZx2c+8PmLPooFXy9n3+FNBxdn1tEy7B7eYP2Oo1+Ye3
	 Tatrl2CDNXaIbTH+29CZBRMOyHg5tJogsliyQyP8sKVh7WiwhZh/OPhprqg5wftiqwaJt
	 vrAPGIk7shwF1CrLdCPkNz5fynmJMdHVzjp+BwokK5iAOQFPdh5ncth2ohKirebIPVp/P
	 v3DArz9Jj2nCAQ9tUH/ZhD74FnCve9laRqYjkGBeYDq8w5z0d5WIzG9X5yj2DI2iW9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
	b=w68hJ+Om1DCgBRcxMBvH9OjfzjTb/hc8qK8lX+z7XWmcHo/KOUb09KWRk2r0pE5uTmHG
	 SwQklvtoMxJRiIpVz3E1uHmcFuqaE8L1ep1wjqTAcRPEuU/ygY0e9tHky/daIOupr/Fkh
	 xojF5iCmgXgA9z8g1zT+daLT+n8T19aAPqCU9AgnZd9BqxoSaSj1GTXFLI2qCSZFz+Lgd
	 o1Su+lAgEGI6TZT9mhdWOCfoP8Q8sF7+RlmOWwq7vS1pEwK2Jc+6rghb/kJeUXJcZL9C8
	 1GxJ07Sv8TeSLJKupt4Ymvg5RgHSqU0lqfOXoUzM6B2Q58xG/LrM+dBFY9bEF4NTf+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weplRR5S;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D18606A339
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D18606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weplRR5S
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f04aa0b54fso470669e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921415; x=1797526215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
        b=weplRR5SjfR/7eR8+RzrHXpZHaj+B2iQ8CBqGvpHWZbzI5b6n79BlUE62KaZSTUzGq
         4F38on4V8PLx2HB3HmGFrIdb8qeOm1snCgoVqH2RP5KSj4pFfhUkuM3CmXDFuvMcwLYt
         C8faBGppY0Lk0tzRTz+7Y7BRwRO8N/wstfKDlhvHn7f5XDWd0zjJxOAwCo+brWVwDu+R
         doFhoaj7TdDX5xNGMOKn2lroMiqN7oGWjOa40OfR3PqVuVS+lXEXjqhTo2Q6iiNVmXqn
         EaniS0mTe65sti1AnXCEmcgPCqSg302BVhudVLg0Rv489VIpM7gtdKuj5X3l0zUC/Y4o
         8K6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921415; x=1797526215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/VzdQW70cW9McwnEhMdthYpXSK6z0seQocPmdKKuiOg=;
        b=EekIfNoVOGRejMHP8jLbPOcXhrzJCnl66Ztz1zBRACS+r64P8B9TZLvYA1Tbd2tj0V
         rlOil0FAnjdnK52+YHY12CxV6EctEaf48OIGsy62mx3ILxEq81mlhYT53MQcuoyozt/A
         /g8rt06/BwwsFQFJUFKWH6XazLRU3zsXXvicjZEH55hSIJ+NSo4+1eePWS4mAbnG6J80
         q2qVCOwi9f8S77l7IsMG3RoGIC1tMfnfOmfUBtREI2LqNzwJm0lGD3dWUNilbbWKQNA2
         L6QPk1MZQnmiRRRmaTHD3FiYpQXrz/YDgjoDy5bLqMG9t00k3NyQA7CsqJH6Ec6I8gPN
         7JsA==
X-Gm-Message-State: AB4q+uFrCmache6vjSOScm1x1V7BEwI0jXO1YnK0SeDeiEQAzndXLhwN
	uuOdw063FOogvo+GKrEVdRmKIcBxqeCnDgzwyKNC3honl4aKhCX2rVXSbw5FztRz
X-Gm-Gg: AZFdTZe6O80KW3mLJJg0zaQD+UaruZzXQ3b5ZrTDFPX1GkOnVj6S1ybSrO+axhEwvbd
	ZrJzxEiEZtLSbqFbVboTHG3hVyNBGpxh9hDLt3mWa87MIhP1N5vRyrwjBho8v8z1DNeUa2xRzTq
	HDQyRwOukbi/XMIjpRa1cvOD6TKPowpQ3LNEMuO5ltFe1pVF8+sOxz+zjAIm7vGk+nKfsa7XwFG
	bhJpy3He0G1zqZQeDqH/C7xpX3KvtZSsRNhqRpF7dApo/rd3/waIBn14KQCJY5nhTPi+8l3fjun
	BWYpw+kwBxskJ1b2Q1kemnvUnCcHvnXH54FMj6X97ZJlhaVrE18KRYhSTauHAUiOXjZeq/hv+tj
	3P7RiwTICUGJ7IxBNkxvGY2WNPsfqDDNK2l1RogKu9XWvyy4fuEroj4pSxyD0ZFayq3iVTVMacG
	rKAuzW+LrYlTIU3dJ36AMlLvk6OhPhuET0t6ab5eQK+SihzaZnj98TNYJOX5adTJ8yKoFZPyFuk
	+I9SmYE0W0AH8guRCO8Ui25NbB+OS7fa8uVpUGnhdwhfvwCasMlabV6IOVhsnoBqv7+Po39Kh01
	59yix5F6yXSNl5hCf4XWducjCTHm3kqb8QI6UReLtnLH9A8uGNHNO0iakbBuCYHGmbgFGgAdvhs
	i0VXH/vK/iir+WaU9+NiM08fZTCgmqW+qKP5Aiedo1TdpAGZd3tVxwZD7
X-Received: by 2002:a05:6122:1c0f:b0:5f0:fd1:c8db with SMTP id 71dfb90a1353d-5f0532d1348mr3529709e0c.6.1796921414929;
        Thu, 10 Dec 2026 08:50:14 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.13
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:14 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 01/39] doc/functional-gap: Document GAP test cases
Date: Thu, 10 Dec 2026 11:49:25 -0500
Message-ID: <20261210165003.3579200-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

