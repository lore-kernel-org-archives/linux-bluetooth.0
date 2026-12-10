Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921423;
	b=fCImEULGEgmaaUE4Svm0/mIEYlETeF1VdjIwGCREtgUkp+0qPQo+fvesYwIXVLC2f+cn
	 r4Km9zpeLXmcgjsMtUFBf2PYOkjDfF2OFNfC4UTk9BcvqUDQUFpLMNWf5/ZfV5+AREh6a
	 TPsVm1P/iZMKZsT00La2Yvp74KZpfTvHK3QgXaSDh6g5n8HC4S5I9L+mWwaS1S6kEc2Um
	 xF2pL83kvlaqO12P1+N8o0VASZuVUbVi7bwVyVoBqH9pzDg/XhkTaZHZm8zA3a9+UH2nS
	 tHqco2T/5h8ru5aC5ZMYQ2qxS7aWyDVSmU4tH/0NzwBY5PNlIZNAzIRE3zbBL4/SUFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
	b=WoJaojj+XyNb6e9Lc9ELNXMceh1+CmXj7oMovxF3qvmLPOrcquPEUy3xqQIjZLuWf8Be
	 /R7c7Ga5xfN4V7NS+iziYY72PvSqYPzaPYUeDkZW1+O4lqp0GBX8r9TbUeE3AR7C5MxzM
	 2apyHbaC6VsjAPpxgA/QLr58cHDqdOu5U3b3A93NSyHU0ANjtLHkxyDGCY+4DYxTmvVVU
	 OnWeORJG0YqA7O5Ti/ms5kOcSFBDWvHRY4/+Ft2TJBzHY5NzLTC3ee7xph5C1jOfkpZpI
	 uCoXS0/H+EfD5FC/StEg3kbSDkmHzcahk7xh8rQy7uELyc9ArOSvQBaZa2Mwta3lo3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICu+oQ5i;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86C8606A33E
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B86C8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICu+oQ5i
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so533776241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921421; x=1797526221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
        b=ICu+oQ5iz6VcbvlXYETn29WPZmc9MOmSG2zjUpe4RnvjtJEmY6Dg/mKv238VJ5zQRl
         ZhIZfLWMmwY2g167X+LM4uLnNZExlVZoF8nfp8fCUOiAQKuNFWbRKLAqlVt9ecsY8jGa
         875spOvofd6tNGujl60flF3v7EMIOBq+vdXmFO0vhc+4ul94/xWxam1dMQ+wWykpDUFg
         vCR8Dz/Xw8TeV1BuskZbWuywbACYNGLKyaNE924JwQDvNajJmGhiSkwfUS4OGrOn4XsC
         xtqyKK1RdbKMX2bvYxa4l6doRfkUHo8cKu3vEa6GYawcB/zwuamrSNmINEY3823IUEPP
         Xr1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921421; x=1797526221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LFiA5s+3Y61hk9xKPvU9aMSkBT4fjngVkbXzgyZzdYU=;
        b=X1PVjw9i0ctjpHpmQ5tur06Yy5p/VsEDlLLk6Sac0SH+ssbKlR9ZgJ4CR5LEnaEDsS
         xoscWM6RIQKPmbxZPT2whSDKmr6UqeXjZyuh/jyuI9HFz9v4JhoC/zE93Qp61T3au5AN
         KoEzPbTk8skN9mw6ztRnRIVwppTElppUenEXdVu7WQ4D9+jxmYaES9rJlbAK60AFFj+h
         phkvhB26Ry2j4I+uFDg1FiDMI+RGwjnkKfUGhtcCNBBLWjhYlrng9c7lFERRHSO3Gj30
         WxmjdFbHvPqLCZ8PqYVjbw0mJ2y7Ndo9LOjvo0ELn08Xrsk0PP3axqAuJikcjJKNQy+C
         0T4Q==
X-Gm-Message-State: AB4q+uHeMuUmLeYloUkhjjgonhIooL/ICIP7Z6giUwdlG3Oy9eMx7q9x
	d0jpg1unUpH0OF+mai26hXy+UHOFfrfenACuEjrR6T3OFG9TdN0Opj/M9RaX4mBY
X-Gm-Gg: AZFdTZff7LC3cfQC8J16P7S5IRWaPt0Nv82iOK5lzIJcyzavWvz1qTZIPp/4+8aOWYX
	NBQ4BEkataF3BYMDJmgCPE22Fwi/xjymoXALSBuUo9WuVCnePTee7/Xy9g9IqZwxWDQj3SyiWKA
	EDEVxNrNvDercyHIo2xkSx6iM5sny2cdR8Zql+sk1olMXMokrMf34DEKXdm/SMLp0XKbhT8akeB
	T5Uv6xhYOwkk3UmCpXfE8a8Q0IceALvBvDCfjFF/0SKsKucIQRToPImXHTp7NsS854SMWhTnY0T
	pifuLcqW+/B05jIO7N1zpyTd+dQlCsOi1784mlGi0U8OIjnN0NKXgyq97mKNJcuN1BOX6RzTQtv
	l71sPWfelTsNQVbiy5E5y34ao/mhlIHHFiqDUIDLuxrKHKYrhPqAjT/JtyGIt6E13EdBxoA99LK
	JnJCkiVMGXBoUUy+sM7g3ln2CCXQxJZizCqNrqqRdQoUiUM9qlTaHbrUipWDKovys4THFc9hHId
	QVyHWIpEL4UDzZ1o6c1cd0W/WyMDZbjNHJH3tLqgt9Qg55e9P9i55tPV2zWxJFujFRURC7sp5/d
	6GapqotnnmWbiN1x/I4N7EdAUnI6u/knQ462SQb9+z3VXhTi3uX6Use3WiCnUuo2fjcVjnG7DVC
	jTdjZPrvGUffUFvaw2U4jrLBxIN3YQIQuuQMxsyoRHu4ZQbffDjQvNjvVtUD+g7v2kziRg8CAfi
	h/
X-Received: by 2002:a05:6102:3911:b0:7db:27ad:6ce4 with SMTP id ada2fe7eead31-7db4908aa56mr4307985137.34.1796921421528;
        Thu, 10 Dec 2026 08:50:21 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.20
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:21 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 09/39] test: functional: add Object Push tests
Date: Thu, 10 Dec 2026 11:49:33 -0500
Message-ID: <20261210165003.3579200-10-luiz.dentz@gmail.com>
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

