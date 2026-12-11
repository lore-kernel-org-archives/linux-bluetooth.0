Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005890;
	b=MsvLBERjruJE3dyEGv8DlHirdZkROw1CEZfWimEqUMxEHXzqU3yH2hpj/ewFYnlFtEVe
	 Epdm57SBHnI4GoMRXn1T4KeQqg6gJlr+9WI6muXECxre02ymCAQbLzzu4WbJmq+ovniXU
	 hJsd25tOQTQUMgsfKdd1MlvLUX4AZ9um6Q/zQAhwkrcA0QY/cvCeh9t4jb3sGno3lsSGf
	 T3sLjHqX5hPSbmP8V2fHm6vLZ2s3+kLOOvr8ZpKNpIpRCU3DLjI/Nr2CQqi6UBPgegJN4
	 awlXOeXWGvxoBwlnKsWI3xDwJPu+n5/X/HG4d4S6RIV/Xahtw5MryUwsgGiJSqc1FlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
	b=wv3zxwShoSwWE7FKtIimgNknkxRD+WKFg567jbGaVXN7UjrqTxgH+wcVqa2+hVEzCsV7
	 EeQTqTH/7SBrHeW7rBJcoa3Pq3g7IYmm46i2DO8Dvsj8bjFDVETCzS8bLpl/eANoT/mTn
	 5zC81R6kI+559g0bke6hhOjzDjihjS37I5VI9C5d5wkBP7BkRrHGuEidybbW7OfweMEv8
	 G2/bkJPYWj5UcJTPZgCi3ifZK2LYIfIuo8jGIdd10UnYsMJWhGtkgoyB13W3Hc6Tf92md
	 qyScfWabuhbkCG+UuQfoF8LD6l7eWi749f8cqV2qWNQ3EZa+xBNU8Bo127NGfcAQctw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhLW7d+B;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A717606A687
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A717606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhLW7d+B
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7cc013095d4so391004137.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005889; x=1797610689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
        b=RhLW7d+Bk2Vq+TOV6MZey+ELJD1JMxRlZekjgIKwR1vL/vskHKsR2me4JZVvzy1HER
         /injiKzaowBlQsPtI0R1gxQITMpLLkVRckPw8uKvRg2ULD8ES31kbKfwlYwZff9sz6pN
         +R2LBRNmatUrExwMCyMQPjS6yyOmzkr8o7fUuyPl+Lop8t6T0dKuAOUjwL+61KCZHP68
         zEYgRzZJEiuzQI4rtaK48VM7o48cn2wbLlp7zBv7VMkb3eAeXBr4DVpisSqVCTbldTsS
         r1yWsG0pU3gjJLYpp+2VJBeA3TzTPP7iQJbuDeHlrmOL5ECEvOZ8u5ry0FLwCFL7clAT
         Yd8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005889; x=1797610689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
        b=Qu4kbBNIC9HWOsf6DZNY1j8igfVPieNORo+oao96faqiAQZPq3of1yztk3+oMvS0Cg
         w/dwJlSdx7U1YoI3jLx0d3XHX6pQ7IFSg++4v2LQsbmI4nFS6N41fjFtDRbYNQ3dV0Mb
         DpT0J1DBql1vhpUkoP0fwYNUEruZiwmQz3gjpBlnSssWpUnJTayg8FC6bCIq3JBVsj9n
         eRMQlVXHTsHZFbxu+g5PK4CkItAyAYLwEOQa9d+ftlRK4Et5dvv/oL59WfnI/+MuzA3F
         pKLBZNb/WooyUFIX20jtCE2mw4GsJA4brQj70b5XlzCMzgtdliutoiYVUaVPo0jGsiUS
         M6nw==
X-Gm-Message-State: AB4q+uFdzYmMv+B6SEiIh0weupXm4kY5Vj9Xumz3L419/8wH/W3StAtm
	TKvGM8rW0n+Z9zH+QUsRcJJcmXKhuFGP3imRRw1YNOD3q3p26SSqn6TeCuKvKi+M
X-Gm-Gg: AZFdTZcHf9UNqZ7QQM12wzKDArEtkL3c244+vrGQyfJXMwzOhQTpLtLZwZ0HHj583gB
	v4OHdhBlFEo/aDuQEru38btx1BknlUtRHOYc6+6MngSQ2PXwaNkXv100fWVTg5vfSa61nJay8SU
	OVvU/ik2uE9wn3e1M1ZW4RFvyYqWcSsvNoaqjMTl1HzpA4bc5f2rGyMqE9xwwVGgx3mVYItS73f
	EO1o0OSEdeiF0XyO227l6QabUTTg5hHXPQWRv8Fr9G/0FHHIwMdWklvm2PXg7aOqDh3vMPPyAg7
	yNNFqs0GwYKcIZ9H6LRVquiVMBoc/wwLePLLqRf9eIJViQiE6jpF0jJeV0oBI71R49S2nvfPXRA
	SHbaDxRGssuMZR8An6ZshLczcRKZ4SBkvl49FJS0UMNhX5L6ahZWYlUQJOsCtWSi3rm+TcVE230
	BwIeB6ZwrFazJ+pWrB0kqG0yZs/TLZYrhxpKb44aRr5atHKxIQKV0r0KigGLtSgNsqWtf+ycqNO
	Bm47U+Z3FXy+Pfxdjpg5elJUeEsgJk81Rz8XMC4MmV5ncgC+0WqLkooPexP0spFyvbHQY3Io8w8
	LtYO1+vT3TOyET1EvLJKqP5C9C2tSS1qwKtz+ox+6Llg3qTUIVisSFwGg+owFDAaQ9ghU1i8FMa
	KxEDKwGMZ2KOuZuXfqmqsj5kRs8EhFBA4Gp7vKKwyZv/h4Pv/MCZuPug=
X-Received: by 2002:a05:6102:3590:b0:7a7:198a:c2c6 with SMTP id ada2fe7eead31-7db7340762fmr2275649137.36.1797005889425;
        Fri, 11 Dec 2026 08:18:09 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.08
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:09 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 21/39] test: functional: add unicast with HID test
Date: Fri, 11 Dec 2026 11:17:25 -0500
Message-ID: <20261211161743.4125097-22-luiz.dentz@gmail.com>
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

This adds test_bap_unicast_hog, checking an established CIS stream
stays active while the initiator scans for, pairs with and receives
reports from a HoG keyboard.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 53 +++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 5d0cacff67f4..66930689c1de 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1778,3 +1778,56 @@ def test_bap_unicast_smono_8ii(hosts, smono_preset):
     )
 
     acquire_all(initiator, transports, cis=2)
+
+
+#
+# Unicast stream while the initiator scans for and receives reports from
+# a HID device over LE
+#
+
+concurrent_host_config = host_config(
+    [
+        Bluetoothd(conf=BAP_CONF + "\n[GATT]\nExportClaimedServices = read-write\n"),
+        Pexpect(),
+    ],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+)
+
+
+@concurrent_host_config
+def test_bap_unicast_hog(hosts):
+    from .test_hog import (
+        LOCAL_REPORT,
+        REPORTS,
+        enable_notifications,
+        expect_notification,
+        notify,
+    )
+    from .test_hog import pair_le as hog_pair_le
+    from .test_hog import spawn_bluetoothctl as hog_bluetoothctl
+
+    host0, host1, host2 = hosts
+
+    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
+    acceptor = start_bluetoothctl(host1, "bap-sink-lc3.bt")
+    pair_le(host0, initiator, host1, acceptor)
+
+    left, right = expect_transports(initiator, configured=True)
+    acquire_all(initiator, [left, right], cis=2)
+
+    # While streaming, discover and pair the HID device, then receive
+    # its reports
+    device = hog_bluetoothctl(host2, "hog-device.bt")
+    device.expect("Application registered", timeout=REPLY_TIMEOUT)
+    hog_pair_le(host0, initiator, host2, device)
+
+    enable_notifications(initiator, device, "2a4d", LOCAL_REPORT)
+
+    for report in REPORTS:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(initiator) == report
+
+    # The stream is not disturbed
+    for path in (left, right):
+        assert show_state(initiator, path) == "active"
-- 
2.56.1

