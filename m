Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005882;
	b=YMyfwxrjjs8RWdbnV7m+zMUut/wgQTEkHVq/U0HgEW7B0kxPcnlbhgWLC4ykO5Z2QbFO
	 DJilqSVtYy5VO7WdraDdKwJcBrLpcedyclVWxfPiD3G1vTAliNWkvzIRtcPY8iZ7H7Uy/
	 aIaFJC+gUYqLjbfIe/vlh5N6qu042ShEHc0wAmHWpBVe0noo5/PYV4UM3SnQDKKLdxwLF
	 1WFmaaVJ8ewCBK52WMrY+YaT3MgzAKqshxtN2de60l9bJ3aEMGdaHMIk3+gVqucvvnYlk
	 NaBPO+0BvVYS7pdHIlzFGn9STolnqpYXHjc8LRInVOdJ85+5C9R6nduv5HXVqf1G9EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
	b=5BaLteZDD0i1qboS2o1GYwT1GLjhG4hwekUZDGduh3kDdJiNluWtIt53hSGUz2Lvz9EU
	 tZjGGeB1ZS+XSlmitDSWnV0JSRpg1H2Umgy/JF94qRKozS1jgKnaDAvzHGG6nBU7F9KUi
	 Hkp2RL5t4uXWTU8RRp+Lup2psiU1hF+id/mfc6Yduur6nSk+KDKu6UH6b/08vMoLJHWMm
	 7kBTWjH7CZMFoApRCd7u61YmnoYpz/nLaKhWtKZQPrq5QlIChAl6qIGGl6+k9HffumSRG
	 bsUdIW/NdWk36JakZRl4vqe61NijnqpSF5WnQUeqjClg/cubdNQOeij+GcYJ7WNS0+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNn0TxrQ;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19BA606A335
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B19BA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNn0TxrQ
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7db06eacdd2so224591137.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005880; x=1797610680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
        b=TNn0TxrQ8xFkenc23VUWpFh1AZqvb/Z3a4GguJ2BNfsEVpljHGLLg9idFAz70H2/xz
         g2l/vaecfTnh7zKawDOvJJSymYLG3s4qIF5MVbeHTG2xTzSRFiS1650J2b0RhlpsVkOe
         oKKtkPmTvVtE67WQJUuClV1Ug7ro8RXj2trQUc3RkONxwSUPn4ds1GENWUt59vSdZahO
         +FLmzu8eXHlSmQohnee/SDmxP7ISey4aTSEnoCp5HLPjlZN74XXzylTw4fvFHWOOOZzZ
         v20gnoMC5MbSmWu/Dtu3NTOA7qDAwcKZIi0OUUFTQ8dvLhT4EfLl4Deso80++ccFK/lf
         IkaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005880; x=1797610680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
        b=sEXf1NObIJThosUH/ZrVvpNCJTc9gz4/gzfP/ZKg40/mXfRDutu6kv1CFjFTRsoSya
         OuoV5KwMIj0ipzU1WPUOxKfX4noxbK3CMYqwZTReWTfjThWITuAxTlD37dHMkQp27lo3
         RY6tDWST5TEz4I9HG8FhkeF9M+/A9Z5lIgOUzqqvJbnG2777x4h0gz04Xt4aG9kUAvFg
         /3XjMezs89Ao/0Yh+IwTC3QFbahW9CkRUYQ0tz35jeuwM4O4NMBpO7zshFeugbA1wMrv
         C2x2qivLUOn4Nc8ejx2H6iWITMGBBopxle6otNMx/bBCjWqr6GBRc52lNdCOMEP6cfuL
         72yg==
X-Gm-Message-State: AB4q+uFxXDV7190kAPAMKFMudSK5bNB62m9ZDiED4SHwkODpfedudjmV
	tiO6gLpqwjmmxRfELLiFgjAB3amY1IHefNVwzVNnMuYv9oNBw2kFbIqakB4etY8q
X-Gm-Gg: AZFdTZdJX/69wZdEQnCQr7n2f6jRuK47SdtCLAJjip0Tk2SzZuNCzv2TNTvFpundHOM
	Q6aPbNtH20b1gZJO7/P3208MhZC73bXlYUOT2zYtQ9VeVybcUp6A34sJNmZUSHHj6pJCH1yQ3ab
	1xy+wLm6VpnSzWu27RwfMAme/Bnw5DyvoCLvzLMf2Nw9DuOpI1I/BWNnt91NNX8F/XsUebW6spi
	MwDn93Z3DP8zvv99V4aNLEv+SZtpCXil5NawloNTW+PSxF9Ixt4Gw4FSQBsFMRynSKDt+f2Zh0m
	6BPo2VpIrBm6yFExj/06VXlXRXO7pbcVxONUaLPqpR6CUdrjDKdb5IYhVk4jGOEuQZii+S/vBqz
	xv019obYq1ETeyM9DV7rhvN80PCG2JzKE9BW64Ao5kfC4F+SORbGU+QLFOfJNylpntbO0XXfpbX
	7jBbCQO32jm3Rlf8k+gY+EyFcnRXv5R4FsiNQHlvO10RD1+mSkTcFpaTrf+YWXiWxRq8gLEiMl5
	ttTDxmnwuo/aPcwTk1Xm6j6sNzfIYMHLGvjEhQxrQs6ZzmL9EmmuEUwiqLiRO9Yivi2ZiwLz1D+
	M5+U7LjzkBbbXl1oS5trN6XDFk6ljlBRIIVtoUZnFrVaCKTAubfna++57DlXpfAfV0kX2fTyYw8
	KILl8mBDrKKjFKhUjtkO/9Whmkcgeg34Q5LrOpqJqAMeT5bxQj+doc+I=
X-Received: by 2002:a05:6102:26d3:b0:7c1:6de4:9f67 with SMTP id ada2fe7eead31-7db72d7744emr2509971137.2.1797005880172;
        Fri, 11 Dec 2026 08:18:00 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.17.59
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:59 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 09/39] test: functional: add Object Push tests
Date: Fri, 11 Dec 2026 11:17:13 -0500
Message-ID: <20261211161743.4125097-10-luiz.dentz@gmail.com>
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

