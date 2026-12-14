Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269595;
	b=kGMihOXlsmpnoPSMQybvqJ9zGS9ZtO/NWVFH4Hv69lu4IywPJt0nNiCZWJdlb5vQehSX
	 /KY03ajsAzyLCm4L+sHHIBZVSp8LSB1mUfdIbUv8GO5wxCxXX0XvCQSESeBZ/1yQ037xC
	 bLLTGir3U+rd96ecPD0LAG/VYcJgwfxcIGDTWdcGqG3cTFh5kyo9v4iOsnvCK6hTLmJw3
	 5qoMY1L0pFD/ryaLGx7mUxBHtWkCkrtJha2ahLTZTF7r7IKAc8woS8F8wK6En8frEiS9g
	 gxJdGbmS0WPraz5SZr2qhijIgaEZNsCNkUmPU6k12GuRU55UH9cvaCV9Vhna367m7Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
	b=uBPec3bWm3PvHgYjQ8ocQeszieHalHRiFvddJ0Zr8b3QoRINiaIsk4jzX2wRMd9qJmFb
	 v8ljqxbHXy22IWsau9avsHNkyptMgc5twjhJFC/XM6xtEqVdYu2bmJ88gCHMVt9zP5u02
	 lSb+aIQ/MohjXqPShoDOdFyTkKxxSRBg4TZLcHkdXnSwxlyPMwpeDGF1PgaXtsZJDjflz
	 ujBHd0b6DEXpXyICLKJuqRRyDJCQiyt5Zniq41iG5u9HpYVcnRVzdLaegH5dFfwYqua08
	 dS+t8P4lb3x7VEfhlWFwcSupKGS56jb5EvzATxJrM9myopI+Nebd28p7KdBNzmB8lfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ynNfLj9/";
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8B8606A697
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8B8606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynNfLj9/
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99ac154431bso588045241.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269593; x=1797874393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
        b=ynNfLj9/FIPWwyBbZ3wciralR+Nmt/DQpLwKw6T5sDYZ0NQQOWZnQkexMIxoMk8Gn1
         DMwyRBj2zasX2JiykO08PIlclHMFxyk2UUYSDDBL2cBLTkYg00lOy31nQOxC/0FZ4yE7
         YnIvOCLm1/8RYQuFI96qFxyhIkGwMEtskI/NPwbEdcq8NVouku7Lov3vdGosrMvW0wNP
         A+5Af9vggGJBUFt0oBusNtE442OwTlZ8kUVI2CVBuVqYRJ8pUsDkjURUKwvmi7Uavaid
         TDcTuYAHKyvR5VkOnIdHo1AKyAQa/fvws3VlnhSGOUG9Hf9EkIf5wn6fucUOqT+D6cq7
         ONow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269593; x=1797874393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
        b=CAsC6xZs5k/QBfkWDDIjlBYam+fFIDaMFI10Yuna9peguvqwvzp6cWbRquODxQG547
         NtBpxhszVaY4HDEcGfHDlppL6ggoIosD1jk5LiC6bU0wckLw0KyJEk5y7owVtdEZEDFH
         7CZ75ey0cKllN1RtaMKhe9lU5Pr5S+yI7yY/wa0P0zZI0tKdkuGMU8ge+Shj6FUu/7SE
         uw2CavVbRMvxOOotZTSS+Hd4OUWnDLu3445SIC4rghsLDmb1x8HIOwOO2P4kywpJPZNS
         y7tn76LtDGtjaZuX6FicSkD++zLMf82E2Af74haQzGclWHu18epzbkiBq9rIrUx5ohr6
         lOGw==
X-Gm-Message-State: AB4q+uHDG21257K7msYFWKF5srgfqnXd2y4sRXb133IIxJP41bGJdiLa
	1Gc7DIDZ3CqcB4q2PYhAefPB6x2gHInc/6XcYG+CQONbIG4r8QjHFtN1bN6o7jXc
X-Gm-Gg: AZFdTZdfqZnk5ZKedQY+yas0Yegkv0n+xkc04EPSU29UeV9FJnBHGQVujhVGXCbjM+k
	U+YWJnfw6UkMKrFPheKilK7J7SDJ0t10sJSpA6+wuVMzpkDaXiqIIK+H1Hp5O7nvyeqXBpO4sor
	CMOxCS+QjNiFtYgZf8pMzrQH0uOmTeEVszlUZhoyQ95NM7efmMvXDCjxQHcE/VdjRlpijKjO6OG
	rYiN76rIEA0yxlRqPaLc0WIru7R8H/QBDefQHXbDdgY1svM6ryNY4iB+APYqNWJpJbZLfxmr4LX
	5vy475ZmylRecpyZ1sqZafBW9Mq6AWpviYId0GM/zBGNfut2XlWiCJigDonjGt01KE4/8S0JFSg
	wV7mSt88NNJVZbJlBOm+2hamoJRF6AWlWBfRJ5AJufoCdB+wL8JEiuPJTCpWh3GMiMtr97bwv6b
	7uJxMob3sm8a5qMgfsbc43Cz/oakO0eSem1ZNKS8Wa55LhYGZEgp6JqeP7su77HniJAYKzK9Lo4
	iaoGEJpDyyUVdrHxn5C51rEzZ9mGIofYUm/8CPb9MQ01wGSY+yQ4elVvU68TB59FzdfP9DK05NQ
	1FXMY7Dxje2ucPTVWb1gtS75L38XRz9QOYh9ecoRsAyWx3Y4daFmWNVhzYG/NSVMXKPVYhAn9HI
	yFVdlpJVW+oJHwJ4mcAl2vVJOQ2PVqHDptrcAfy+YzbNCgpkWpHapm+s=
X-Received: by 2002:a05:6102:f81:b0:7db:1519:6c31 with SMTP id ada2fe7eead31-7db88fb4d60mr3795608137.21.1797269592622;
        Mon, 14 Dec 2026 09:33:12 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.11
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:12 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 09/39] test: functional: add Object Push tests
Date: Mon, 14 Dec 2026 12:32:24 -0500
Message-ID: <20261214173255.1070867-10-luiz.dentz@gmail.com>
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

