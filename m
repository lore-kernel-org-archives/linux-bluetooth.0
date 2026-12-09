Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849458;
	b=ZPOlBru8tkr+aYFWYMnFKUC5fYGFYHnCJraiDzAWpL7K8hhTjOCs1E3k24a9PlBlLqGz
	 v5v0e3KK+iJ2Gu2BlZ5CGYMzbWqJrSy79VAPuzmQgfQJUxdTYZD7f15aAngkZ+/7EL6h2
	 4vhkPLRyhSHIc1X5TLRr4H7w3+0EkrQw1cM64ZFZ7Qsc7d4HdIZ5Gbmyu1RYHUZst4/qQ
	 gGLO0pCvKzS430RHG5efH9m6BMYGYUSglvgxarDHzWehlNEpwRk6IxnHAjZeMu44DnVGG
	 0TtlfQDkqIh83lxFzuw7bkoOXH90jh6dQLHsX3XH0MuCBRaUZAEL9wgwuKgcnwADzCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
	b=Eu/ezD9VGuj1WMmIsGlcWrumIW89V9f3DrN+ag521HbUzIjapOLVdY4PwjnkGqFfq6Jc
	 Z5Jt9M2EaPeyxWkoqG93C9HOQMZzsJld7Nkk+BDJENfDVtQT0R1ntygMVDASVRAf8VxiI
	 16Unp0Ax6pQ8xhLzW/XFe8Rs5+wvzwEmhZrUtvi68g9uGG5Hc5TErMgyUznczI8hwS1u8
	 Y1EAJ1RbLY0SlpywdmiRIoyEqIg4HLuX0NTizZz/5NKeYAKv4z0dxN1exeE5icU8dgxuY
	 jpKmUQbsV3nk65PqHLi7H0ANA80RBJp8Sk24Gokx4Zbi6+Y6Leyurhbf6LTaNmm29aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptpI5ta2;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9C2606A329
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9C2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptpI5ta2
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso472016137.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849457; x=1797454257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
        b=ptpI5ta2HGQuaE7VBhXXCxn5iZT989NMwG+aUrQJZA25hHUxrf7wouS0Wcxs2knu7u
         6fK8V+/2yy4+V0iM6Lkosdu2XpvxCfZT9OgTjZtifXdSmGVv7y80QrmsIT1h6Y7/EGMW
         CyHshal1To5UMbYLEvmf9QY56F/pJetrMllrt3jBtll85KAuG0eqHFcADBkTskhqJ38K
         FayBc8lWTpQVVMktpf+S9FOl5AsQT9rzS0wMQXn4zsqNSvV0F/kl/UIPJjW8yqd3ZarJ
         5QgLP4BMcLg+4DCZgNIntYrA4HQLUKHygALifRCPbWHJ9LNeVX1RdOADTJViUQ5OTaXD
         vPlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849457; x=1797454257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
        b=rfzezrwmH+5k07ZA2j2X4CaUKi2p2Sw0xXo30Dhkm9oXhq6L9M9WCK/m3+BK5cOfhj
         AI4k5Ga8KOsWf6y6GSasKJEeJ1LS8PP/oSpfaQ64t5Vz2G2LWAxspa/epyWWEhxVaSwe
         W0CesnHgcNzg8P0YqQfeX7KhAnF9IlpVE0FjFq7OACO7Eu4bqdePeuy21ABRDDiVMZ5G
         77Z4LHQTVQabSFcI3oh1DyJOBpBu9zK/ftBV1oT4laTZBKlNHzhqeAZZxOvPNINaC7/x
         xhjl2HFOYxsM0v4+YytS82381kM/6K/OI2M7h5s/S6po1lGR5gSPItdEnnwXETjK4eLF
         cdgw==
X-Gm-Message-State: AB4q+uFsB/smdybTXZvQsjOMGrWV4WZwOC8KaOGKa3ctABo7TdEIdZJF
	1FclSrpqAQvzsdbCKo5JBGnnKhIYjLjh/LqhjZsWVz3mKW0jPepuIl1Q9YcQOA==
X-Gm-Gg: AZFdTZe/c3YCAT+Oo7yrFqch25mG5ec4jYJyA6j3XJ/0FG0dGMkWPLsOogVASlaBbqc
	YT+kTeg2mHCrkSuGbe9TYXCQ7utZ8oZOVgM10CU4rj7Vx/k8Na0tYpEQVCF6nJ4p/62rYy9AEpv
	ubS45UpM1ami3Q2eoXTx0PL3gSLQhGnY5W2ResoMSlipAXWRtJzA3yRejMoLfGREZ6ZXGSlAwvw
	DbhmEnQr3w9LkNoisMRAAPA6m0Cv7CCc4SJO2UYAyT5aHbkz0HaLWILqOFvZUYcIVsbwiGyC6dm
	Ba7aJhx1vb7m4G4Z16PXe9vSLcliGTdgmautcXBeHREIWrKX4twxZ6BvrHrUSmtyEwyPQ9EVxyZ
	hchjN7YfWfIpr24jiqagCZLwSnBbWmo56Xj3UlWJM6+zInYVCUQIvRPVxMqN/RRDe/xfOhCkiLU
	CnjSNR8E2nEwHyKSXKgzzMggCzn/nEIzKeCnJyz3rHuOpqF1xJZH4fC38ubHhQejC5/MXFGZWwt
	59Pv4lSdyJlNFYNWEMrL20wU8NdAoZM0EIrjGXqC1SDmZYFHyU516Z4kKgHJ2GCgCNU1z4ug0Zk
	kC2EQCCUzQkLaCjBJN2rSR6ziE2VNxRkY5f4/pFE9CLFvGmL3thlyZXQ9XjHTDqNAJm0mIm10JH
	XQPP09lcRvpjMkceeojwVXc47w1gcGBZ8deiRRfg61wfUmhn3DrG/1rkKQCMqYBqcvlsiUDNh3j
	pc
X-Received: by 2002:a05:6102:6a93:b0:7db:1778:fb53 with SMTP id ada2fe7eead31-7db48fdb7ecmr1744802137.32.1796849456980;
        Wed, 09 Dec 2026 12:50:56 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.55
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:56 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 09/17] test: functional: add Object Push tests
Date: Wed,  9 Dec 2026 15:50:29 -0500
Message-ID: <20261209205037.3312681-10-luiz.dentz@gmail.com>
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

This adds test_obexctl_opp_send and test_obexctl_opp_receive, pushing a
1 MiB file with obexctl to a host running obexd with --auto-accept, in
both directions, after pairing with bluetoothctl.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_obex.py | 128 +++++++++++++++++++++++++++++++++++
 1 file changed, 128 insertions(+)

diff --git a/test/functional/test_obex.py b/test/functional/test_obex.py
index 2153510c351b..5c5b85ab0be7 100644
--- a/test/functional/test_obex.py
+++ b/test/functional/test_obex.py
@@ -12,6 +12,7 @@ import subprocess
 import tempfile
 import time
 import logging
+import hashlib
 import json
 import dbus
 import threading
@@ -38,6 +39,8 @@ from pytest_bluezenv import (
     utils,
 )
 
+from .test_gap import pair_hosts
+
 pytestmark = [pytest.mark.vm]
 
 log = logging.getLogger(__name__)
@@ -273,3 +276,128 @@ def test_obexctl_list(obex_hosts, obexctl):
     obexctl.expect(f"Type: file")
     obexctl.expect(f"Name: test")
     obexctl.expect(f"Size: 4")
+
+
+#
+# Object Push tests, with obexctl
+#
+
+OPP_UUID = "00001105-0000-1000-8000-00805f9b34fb"
+
+OPP_SIZE = 1024 * 1024
+
+
+class ObexdAutoAccept(Obexd):
+    """
+    obexd accepting the objects pushed to it without an OBEX agent, so
+    they are stored in /run/obex
+    """
+
+    @mainloop_wrap
+    def setup(self, impl):
+        self.log = logging.getLogger(self.name)
+
+        self.path = Path("/run/obex")
+        self.path.mkdir()
+
+        cmd = [
+            self.exe,
+            "--nodetach",
+            "--auto-accept",
+            f"--root={self.path}",
+            "-d",
+            "*",
+        ]
+        self.log.info("Start obexd: {}".format(utils.quoted(cmd)))
+
+        self.log_stream = LogStream("obexd")
+        self.job = subprocess.Popen(
+            cmd,
+            stdin=subprocess.DEVNULL,
+            stdout=self.log_stream.stream,
+            stderr=subprocess.STDOUT,
+        )
+
+        self.log.info("Wait for obexd...")
+        bus = utils.get_dbus()
+        adapter = dbus.Interface(
+            bus.get_object("org.bluez", "/org/bluez/hci0"),
+            "org.freedesktop.DBus.Properties",
+        )
+
+        def cond():
+            uuids = [str(uuid) for uuid in adapter.Get("org.bluez.Adapter1", "UUIDs")]
+            return OPP_UUID in uuids
+
+        wait_until(cond)
+
+        self.log.info("Obexd ready")
+
+
+def write_random_file(name, size):
+    """Write a file of random data, returning its path and digest."""
+    path = Path(tempfile.gettempdir()) / name
+    data = os.urandom(size)
+    path.write_bytes(data)
+    return str(path), hashlib.sha256(data).hexdigest()
+
+
+def file_digest(path):
+    """Return the length and digest of a file, None if it does not exist."""
+    try:
+        data = Path(path).read_bytes()
+    except FileNotFoundError:
+        return None
+
+    return len(data), hashlib.sha256(data).hexdigest()
+
+
+opp_host_config = host_config(
+    [ObexdAutoAccept(), Pexpect()],
+    [ObexdAutoAccept(), Pexpect()],
+)
+
+
+@pytest.fixture
+def opp_hosts(hosts):
+    """
+    host0 and host1 paired over BR/EDR with bluetoothctl, whose auto agent
+    authorizes the OPP service on either of them
+    """
+    return hosts, pair_hosts(hosts)
+
+
+def opp_send(client, server):
+    """Push a file from client to server with obexctl."""
+    name = "opp-test.bin"
+    path, digest = client.call(write_random_file, name, OPP_SIZE)
+
+    obexctl = client.pexpect.spawn([find_exe("tools", "obexctl")])
+    obexctl.expect("Client /org/bluez/obex")
+
+    obexctl.send(f"connect {server.bdaddr.upper()} {OPP_UUID}\n")
+    obexctl.expect("Connection successful")
+
+    obexctl.send(f"send {path}\n")
+    obexctl.expect(f"Attempting to send {path}")
+    obexctl.expect(r"Transfer \S+ Status: complete")
+
+    wait_until(
+        lambda: server.call(file_digest, f"/run/obex/{name}") == (OPP_SIZE, digest)
+    )
+
+    obexctl.close()
+
+
+@opp_host_config
+def test_obexctl_opp_send(opp_hosts):
+    (host0, host1), _ = opp_hosts
+
+    opp_send(host0, host1)
+
+
+@opp_host_config
+def test_obexctl_opp_receive(opp_hosts):
+    (host0, host1), _ = opp_hosts
+
+    opp_send(host1, host0)
-- 
2.56.1

