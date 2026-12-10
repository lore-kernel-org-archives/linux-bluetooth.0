Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921446;
	b=S9+R7WwNy86oHbryqqN7s5kvAc+wn/K1EnSMrGhPQ0gW9E6aawEkABLxAmJQQ01lGfeK
	 6/26OGJHhm2v0mAF249ePOzIJyrOzRJl/sTdGT4yDpJRG3oEkABmoyVcnquqeDUechAR/
	 34xsc1o15ouTW1SunjDKH5B9b56tDLNz7Yb9ZWKSCjokCOVhLnNzI7yW887NGprKvmz6T
	 RSk8BNOCmCvRPlOW7nnx5ePakffUfbjldnBkE3zVZfecrUYX/KoAbp/8ePsOoLs7C1Xbw
	 nCicHo4Zcq1bBoPAqI8jHd/o3vInRcTQe/IcehvOxnvPk/VLUNDL9BoXVgb6+1vWaqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sLwNfUgdyMLEXR7nEKSHDQaX1zmI6xwKDg+QrzV2hUc=;
	b=gp04QsgZnQ+mJ2UXkD9ViSGFH82KkD2XP+kwEjHU64HmjsIj6ugXSM2qaGd1/syfWUZ4
	 FqanbDvhHZh076pZoqvQqRV9o9iAYpycLK9zADzrIfHBWZ5ehHyxkVKLiC+emrS/F/rJU
	 OUvCwhUZiKb/C21ITZ2Ayud5s6nCx3g5m/s0Px7jLuv/5qNf4T+oEgrPKGsJJgkDaMcEk
	 s+gjDSRaesmQa1Uvu8lH4OyZn2vQm4M7vNCYx+dJingsHHoU2HIqG8iRf7b8KcHoY0IKP
	 O/yan6pKVVzvXTSRpJEHHNTF2HdNtyDnHdh0am0lW0KNkGXMCfb/lu3W6LdmYWcL58w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYXQ4AM3;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A6C606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A6C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYXQ4AM3
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-99e0db26c4bso246938241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921445; x=1797526245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sLwNfUgdyMLEXR7nEKSHDQaX1zmI6xwKDg+QrzV2hUc=;
        b=fYXQ4AM3vJvWKkWjbKNejsre+Pc65KD9mahPdlmlS2upeFnjpN+DG4VZxZ3Sv64efA
         /LTT2FdfKdHhpQz5SrG9aUvHy4DhWa/2eVGSTdXpDGqTJnRXWAJikaUYB3zb7BjrzitJ
         ndDziwP/5DN7oe4H9EKaCm6vAIgD9wqpKz7b3dcER7rrZyJ0dBk9Fg5eK3ktcnEuI5gr
         QyPdqI/tT7H61OAZhGhYwO8/1GEklQyAz2jOAjgc1VFYUhGrasg2xAahoIP+FIlF7Xyw
         Hi4R5GO71aEtYJS/RdLXm+ITluT6bKHhLyEcCoFHXyY468lnKY8pOcCoMYUnetZ046Rd
         25dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921445; x=1797526245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sLwNfUgdyMLEXR7nEKSHDQaX1zmI6xwKDg+QrzV2hUc=;
        b=n0ps46J8bqBb6aIiik7Buf+3lpW/k/fTkerrRuxcquqhwQbL5eSkmp4nENnC30ciGG
         xh9ktt5cxTyfJ5XmL9dNTEWIuNyn7yo+1AQYmO3evKuXcfDxp3XRA7O4tyfgYiQLamPV
         8DvOIwW2nHsQ+ZYGFXDiMg9nYdOciH2uY6TEDor6SXWjoY9WBRG9Z21MGkpmD9Pvn9v0
         uWEdFA4hYRdblWTDkJ+W4NmAL9fxJUqnwdjbesNGfKpRswg5sCiCaoxcNgZNnc1ziO9E
         fS+axdiljwJRK2VIaidtxdgd4+oK/eo9t3IJfjQroLaOLUUHQWbPhk6uu4Vr/dmoFcqh
         f0DA==
X-Gm-Message-State: AB4q+uFZBrzW/Cwmy0u7aKHM/kfTla4W1gcK5XfrTxSJ0HkLZShNuVxP
	qe2ruJVYrqIjkUxD3+Zxgiq005Pq+TISh854cNc1c7GTCIwPSU93Rc79b5hscpdx
X-Gm-Gg: AZFdTZdQUFVq3HyHlG9yaGDGIP2ci5wvug4ihFXVSjxbPZFF8H4HgSC6MwAbSEqAEBp
	m/3H81301RviAsYo9RVcwl0OFhe9g2kshOf5KOQANNpAB5BqTFQfprKDZawNNFd8XKe/V66KTiw
	O0h2qA5cuMXgU8tECanmjx63XKGcCsdBtIQFp2jY9cWt8G1wc1oVlOK/thxQGo8bNAVU0hexn/i
	blaVUqOuCb8IpSV3WIP5BRTEiPZWck3+jCfB58stMWrMLFcJVaXBwxYwe4+c+9LThJdEpELOemi
	C/CudYoVXj1eO4T1pZ1Mc09VUFZRLxdNTYIwUr6spqoC5j+O5IJoKLAp7/DJ7D4IHieGmriYeHj
	jqznVDfd6Xt4dX086HCgKx7R8FG++qRhGmaNc6eeRhNyiWnJ/dKzmU4Y9kbdd3+kiqCRGCtSSM2
	FcCJ0xN5KZ+UUi3dZqF1cTFLjoKxh8VbmqwCbGLobsmFZqAUmexTeXWodXnEgxLm276Lch83T2l
	v+cK8G/R987x1sIb0xYxROPGCcwp7UOqVI85R9O4TKi3o0rw926I11OIwCqpYMTb2HYUXWs5P8T
	0ySibCXnXEbW+JlkCPFmunr9rpItsD1uxvzf01TmrBCaZ4XtrbE3G1koDQt1bAP6F2yFtm49FwD
	0cuDQ/gOBMrnvOJRI07TAiMqY6+Pzhm43dEk9nq0+8zZ3vBd/FFxOuss=
X-Received: by 2002:a05:6102:c03:b0:7db:58dd:b9cc with SMTP id ada2fe7eead31-7db58ddbee0mr3250994137.31.1796921445284;
        Thu, 10 Dec 2026 08:50:45 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.44
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:44 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 36/39] test: functional: add unicast with inquiry test
Date: Thu, 10 Dec 2026 11:50:00 -0500
Message-ID: <20261210165003.3579200-37-luiz.dentz@gmail.com>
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

This adds test_bap_unicast_inquiry, checking a unicast stream of an
initiator also using BR/EDR stays active while it inquires for a third
host, or while it is discoverable and found by it.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 49 +++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 32b67f8700e5..64689a5b1c81 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1921,3 +1921,52 @@ def test_bap_broadcast_restart(hosts, restart_bluetoothd):
     source.expect(ACQUIRED)
 
     sync(sink)
+
+
+# The initiator also uses BR/EDR, e.g. a phone or computer streaming to
+# earbuds while discovering or being discovered by other devices
+DUAL_BAP_CONF = BAP_CONF.replace("ControllerMode = le\n", "")
+
+dual_host_config = host_config(
+    [Bluetoothd(conf=DUAL_BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(), Pexpect()],
+)
+
+
+@dual_host_config
+@pytest.mark.parametrize("role", ["inquiry", "inquiry-scan"])
+def test_bap_unicast_inquiry(hosts, role):
+    from .test_gap import discoverable, scan
+
+    host0, host1, host2 = hosts
+
+    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
+    acceptor = start_bluetoothctl(host1, "bap-sink-lc3.bt")
+    pair_le(host0, initiator, host1, acceptor)
+
+    transports = list(expect_transports(initiator, configured=True))
+    acquire_all(initiator, transports, cis=2)
+
+    if role == "inquiry":
+        # While streaming, the initiator inquires for a discoverable host
+        discoverable(host2)
+        initiator.send("scan bredr\n")
+        expect_all(
+            initiator,
+            [
+                f"Controller {host0.bdaddr.upper()} Discovering: yes",
+                rf"NEW[^\r\n]*\] Device {host2.bdaddr.upper()}",
+            ],
+        )
+        initiator.send("scan off\n")
+    else:
+        # While streaming, the initiator is discoverable and found by a
+        # host inquiring for it
+        initiator.send("discoverable on\n")
+        expect_all(initiator, [f"Controller {host0.bdaddr.upper()} Discoverable: yes"])
+        other = scan(host2)
+        other.expect(rf"NEW[^\r\n]*\] Device {host0.bdaddr.upper()}")
+
+    for path in transports:
+        assert show_state(initiator, path) == "active"
-- 
2.56.1

