Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937126;
	b=1qQCGW03Klg1RoU+UwSnGJK8dTD7EdnM5cvlFUqArM0xuEm/ahxz/cYaQTkUBRTgV5Ar
	 7k1e+Wq6hyz797C1wh6aU/4jSJtm+W72JzSe1kJfH0TlA1d9FqBL+DcaI7i3w2yiNyStd
	 5nxQGI3QvYGap4bVeCyOLRiPK4nQIlppUYey+IjgocI8HTK3CJ7XVLwPghIoW9HBaGCB7
	 mD0RqilR4f0M2dhyCUFm1fxsZtZu1WZNOPvw4uhGNwMKgdLVwYAJhjFMHMFGWRKipSlVI
	 4VgvufprD/e7q33Nht6qg8+IhhHRyGVPXtFkqIpWZyIybWEw+TGqVkrEZWuIMIgk+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
	b=vFl0OBoivKeOM8OhqJsU4neJCJKJp3L3fkzLej7D3yxXkLGCA1G79aLsW6vcz/R55EcS
	 ITyJBDeXjfSoVskB0ly5yfLT/KcnV3R8ioEdLxUP+h2fmUUKR/zTzqz2oBlyT4bd/fmuk
	 icXJTpMjvJSEo8ARcCU6Uew+baITDeTCoscCBhQbKSMNX3LG43MiCxktC7n4RTF1UAmnl
	 mr3mtnCk4sKgKl5ujifSR7+h6sFoBAqJc1EU27RemOTFbckPfuqkEIYJa/2TBTVgsH9uu
	 rCjwB2khyc/Gkq86gcz96YwkqUdqZZAq1Cuk3dB863bWAY35BKJZDIhJrl1CLP0gMeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dF7mksyr;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE33606A336
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE33606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dF7mksyr
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f046d57d99so80332e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937125; x=1797541925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
        b=dF7mksyrN0kbxHerIv/U94Pq/fbr3j6yE2busntBpMTb6XuzRKFQlJhYqqmTduIHAn
         cRVu5IKDvW76jomOa4Z8l6l9998sBBZoZEPlNJk8yLuQTOK8wy3j+y63mBWtk4WJit+1
         f5ECj9BI5qEr98hUSPJHerhyLSZe8sb/lz2dOojlby4z722tFYa0pRzBuzId70pNZ5R0
         +R808eN+XKPtK/st9kpCSfSmN24eMyGCnwdJb8PWqMPO3+brllFklHQ7mkMlx4bjpnn4
         Z3OUK3jV6GcK2AP/rbsu1pCCMFL/CjceMXGI/58pChrxrOanxJ5L3Oe6aJIq8/BiV9Xq
         kt9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937125; x=1797541925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
        b=QG+98k59FaDDmddreUmTcZZNcD4uGjJyiQJXiD+YEOrndW77fas1Zu5spUvo0UVrH3
         2DyzQbwtNJj2XYJE0qcxg2J5vyND6i3B3XTH1bI0TBZowbfH2ycYydwW/Dc6QD8shgPc
         Beb8RC1tcxrjcRupIkSNycmKqzX5yrM7i3sMnHct10OkFN5zrRUm2k5BJKLV/7ZQ6GSh
         bOZnHLauIhcgSptqiZzAOyXKJqH5qNyyRhjF1b8ksLkOFWM5w4k1TseBp3GDx8XTHPus
         zGDDPhcvq4VZNo/Mch9CZoSRUg6PCTg5fgzB9riG7wzEWFCEF1pN8R7vbauaf1+t6cAH
         7bhQ==
X-Gm-Message-State: AB4q+uFE55ijkl5m0sK4gBv5bsZUt509nOEGoFoVxpSTH25BcrCibk0W
	zjCuHM/t6YBaXdcp9ETPE45/xFZhd+SwPEfUBZSeTSQPTKBz4VyuW7UL2jqpjoyK
X-Gm-Gg: AZFdTZf9AOwSb+mUEQ7wfIPnhhF+RgiS86I2k+t0fbZ1OYFhwlOUiJHUvof1Vg9tVvP
	sezcFx5+zvXktpNsj9AuMxLou9T2S82N6Bd/len7vHBPSzVRRTqg6szdaCD0eg1NCzojhQzdg3b
	P6EYzlnbHkXpiMPPdp/+OX2LG2sTIKsyIHpHjdclJSPL5SvhoaMbkRa5f5o/xCzXkjYQaw56h6z
	PBRFRsSxLRi9bdxRaBhH7+VJozK87MeuzssuiA5xQSpyNmi3giemRbhZjeYnMwrvaHWPxXEFEx6
	D4afJ6J3tCGDuXfvyMKoNI7tDSTVkKJQM1OxXZmBkqrtADYeZ74DBe4bn/ZgNuLvDpUe+hqkrMr
	rhDnbNF3mGLHBGg0IqPzcTWhW85THBb1MW8QI3W3Hjn3hz574rKfSwlF0WSu/6APieGdetsAi7x
	ML611tzOjC6yvS1u0fIkLkJdcvqKCwNmznx3MufnOf79OqaFwMG2RhaB5iobGo0f2Z6gnJefaRf
	YB/Qo97WvvKKn1W54fPsxf1Q7LnPB043GRCdU85c8Dm/asQg+fku6O8BWf/QQhSMsZ4PA/mp/q4
	GMjsLVw+MLHXkeJ4QMnGctfuRRzBW90G2QL+hX2RFTUTLfr8vMPPBfVn/odV+VcatQwX3viGj5M
	Dj/QAwQhMfNMDpGNZUWDjlgDpnwiE2RjMtVO6KGnWmHJP3sdmCsMGN8s=
X-Received: by 2002:a05:6122:4d83:b0:5ea:d32a:16de with SMTP id 71dfb90a1353d-5f06760b6a2mr666686e0c.15.1796937125567;
        Thu, 10 Dec 2026 13:12:05 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.05
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:05 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 09/39] test: functional: add Object Push tests
Date: Thu, 10 Dec 2026 16:11:17 -0500
Message-ID: <20261210211148.3821870-10-luiz.dentz@gmail.com>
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

