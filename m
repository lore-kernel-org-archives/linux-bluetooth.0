Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921448;
	b=2Pulrrs5MvFCr9x5lHkOyfC5SyyT/xW9SU8m3vNEZ/s5emU9/UhJliyZQfjyRvpqt6Zg
	 nLpQnLakDhYIYP8Iruv0QUZOIGOc4sNxuVumRUTDYDrDolqmR4YVRXslgGh1RCIxV1Yhw
	 Qmf7Nmu2vdlqyVhRbQJ4/YEo3BoSptGQ612XxuPSPbB4vbTW62O/7wkqfnbN1mmkWvfPn
	 67maORESaCIOX5NcPAEkZ76leyJ7cdsZXdOMtqqPiqcsoGq/glWRQX0RIPFrkkzIkwxps
	 ROnmUOxdzZoQoIROEt2XsriVT4QHYleE4idSdlXV6Jvn5vS2MQ1G8yLxx1aRIwOL9YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EAC2szS3vngMxOkkepM33l/NraX3YrpCAwOeQDYNf+4=;
	b=ogrqFg0vLehRM8I0oXAGNmU1wPs8/VMGIxeD0LH77pjcJR7Z/dPervm84QFZSuux8T7L
	 xpcdrQfPTNARTLdZynHSDx9qj9SqRux3iZhVcWVoSo96zCUmh4h0WfJ2xnHFVXRWqCLeJ
	 slEfuMMaZMKmYpatKgId0RQjbU0J8NHAr4xEcqMxl7kiUK6ieILaps4HFqPC7EsZb64V+
	 jIvCmWeTxWymQDE7P0r1gOQOjsyoWPc5a8E3E1D73HMjn2YLVXQN/ardQ+v/7mc/A+ubV
	 fyp4XBzWzjaxdhf1ljKaKNBNdf6Jl5e5sKMS9HgOSC69L/aBruaBxY5gsY3jMH93IrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o8evI/Sb";
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B759606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B759606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8evI/Sb
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99edbaa94b1so748767241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921447; x=1797526247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EAC2szS3vngMxOkkepM33l/NraX3YrpCAwOeQDYNf+4=;
        b=o8evI/Sba88IKoLxCIrQEzfQBn+c02TutIUAIymxMzm8ZgEY6/KhRs+7IrHFelDVxG
         Jk+vfgTQphlqrKw0+oqsl+rPUBOCo7+hJml34OyVteEKSR7ps4KKzIx80HJCs9Nx+vAn
         FxLnhOHGVyyZ5P45zkMvRvcnK6ctEp+jprpHcds3XznZG4diGxjRENv8WZUCHRjO+zD4
         xPmmoGfOXCRt6iP+Pga0sJJnJ0TdOR6oeXEmLRXPmGgdt77q7r6Q0WIOAX+y9RTeL+Bl
         hMOMPFZP45EW7a87Lo96QELpsh2NU9Vvk1+DZieMc9VSSyMCZDB/1YT0Jf81PIpCl7vx
         nV8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921447; x=1797526247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EAC2szS3vngMxOkkepM33l/NraX3YrpCAwOeQDYNf+4=;
        b=vuoL55V2WEPskxRWDDBXeFkSWIea92z/yLuFCfXYTUnumgJvwcInA/CDiifgv5OyFQ
         y69SsNCjzN2X3wpE6RoIgUB4ywbeYUAg/LSvrGQEyCRSm1siu+ZmmAI7ITwrYXj33M4y
         eqe453o3Z5fImvf1X2OJuAk6cCWT7t0uOj5tNKn6kYIBWKgSV1QAM4v/7pP7XXuRbjWX
         kUuDaPWfQkZLJftS2yfRUoIs1WMLe21aW+ztqGGJuXIk/Hvy0VYMZiINe2DSAuoj36YL
         AyX4/ME9FHJwYrse2Lpg+V6tox48UwtJr2oZy/xl+6hc4LY8pz5IGRnd0RNkLwehaVSW
         9yag==
X-Gm-Message-State: AB4q+uH7HsIyZBgxZjAvwFEfuEfZjNjn+X2WtvVuLPW4yiV/i286l08I
	QvGL15LGtU46tge2PTFK6izWQl/raGDUjDlyYBeIBrIpx2xiSf37o/pp0TiAxCP5
X-Gm-Gg: AZFdTZdeNE7G/BsXhTFq9qHnXrJ5UcLVMVZOZljrg/wJ/ooUMw+okaYLUDE97isS16/
	6rg8zgRNV1S/b5I0EowuxluPRKLS5RIGusMVxzc0lWUZnE+atvcSjXzJgUVUUzZCxh+Hznb6wX3
	1DCNTNexo3QO5LvZtznKPPTiWiT5AyViCemKFcct/C4dpfDW8xi4ZxhCSnwgAvCDT5wTItPAdPI
	IFn3JUe66x78aA48pEGKhx+o6UQ+Tx8apIvGBY/W3FfeIgmYOHmMRTNIoY7wCdDvAj4AdbHy/1M
	zW3IGj1dmWyYMPMZ82UBphVQWqxznfYQiq5zSuLs/GKkoOphrKJg6DAGXTURVxJxlQnprs0vC5Z
	XPW8Odxvj0Ht9mYm2xFT1O/2g+ouxQDBNxGP0aQaWfLmTzYwbMGSccLZeHYnImlka8xR1kOvs8v
	Hxp8fJuGrIvslXwqPBz85h0jbs8bjz91MFSj333hscOwPHRT0EGsfGz7CBLdGa6eGCFo8FYDreY
	D65XhQ95aX68/fZnFYF7MZXzZlVcpolIo6CN3lKS9yoErXXNcJIUVPVqIGUhnarhv7wZMNMP6hJ
	I6ZehCSiMNBNM3Ftz6pwzxFIccUhfPdBDl51CZpTTBqqhi7mmLM9ueUWZKoRhdNoDgaS3UDsf/p
	Ssbf+uKLcEETA+99zT/8HGVB6nScj21aOiM8DgyBQNIg2IBGbmezvlRQ=
X-Received: by 2002:a05:6122:3a11:b0:5ea:e196:272d with SMTP id 71dfb90a1353d-5f0532b4681mr3547969e0c.6.1796921447257;
        Thu, 10 Dec 2026 08:50:47 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.46
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:46 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 38/39] test: functional: add controller mode test
Date: Thu, 10 Dec 2026 11:50:02 -0500
Message-ID: <20261210165003.3579200-39-luiz.dentz@gmail.com>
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

This adds test_gap_controller_mode, checking the controller reports the
settings of the BR/EDR, LE or dual mode bluetoothd is configured with,
the controller being powered on before bluetoothd starts.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_gap.py | 41 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/test/functional/test_gap.py b/test/functional/test_gap.py
index f51f44bf405d..8e12bd9085fd 100644
--- a/test/functional/test_gap.py
+++ b/test/functional/test_gap.py
@@ -9,7 +9,13 @@ import time
 
 import pytest
 
-from pytest_bluezenv import Bluetoothd, Pexpect, find_exe, host_config
+from pytest_bluezenv import (
+    Bluetoothd,
+    Pexpect,
+    find_exe,
+    host_config,
+    parametrized_host_config,
+)
 from pytest_bluezenv.utils import bluez_src_dir
 
 pytestmark = [pytest.mark.vm]
@@ -354,3 +360,36 @@ def test_gap_rfcomm_power_cycle(hosts, paired_ctls):
     client.expect("Done")
 
     assert rfcomm_receive(server, frames * RFCOMM_FRAME) == frames * RFCOMM_FRAME
+
+
+# Controller modes, with the settings the controller is expected to report
+# and not to report once bluetoothd has configured it
+CONTROLLER_MODES = {
+    "dual": ({"br/edr", "le"}, set()),
+    "bredr": ({"br/edr"}, {"le"}),
+    "le": ({"le"}, {"br/edr"}),
+}
+
+controller_mode_config = parametrized_host_config(
+    [
+        ([Bluetoothd(conf=f"[General]\nControllerMode = {mode}\n"), Pexpect()],)
+        for mode in CONTROLLER_MODES
+    ],
+    ids=list(CONTROLLER_MODES),
+)
+
+
+@controller_mode_config
+def test_gap_controller_mode(hosts, request):
+    (host,) = hosts
+
+    mode = request.node.callspec.id.split("-")[0]
+    present, absent = CONTROLLER_MODES[mode]
+
+    ctl = spawn_bluetoothctl(host)
+    ctl.send("mgmt.info\n")
+    _, m = expect(ctl, r"current settings: ([^\r\n]*)", timeout=REPLY_TIMEOUT)
+    settings = set(m[0].decode("utf-8").split())
+
+    assert present <= settings, settings
+    assert not absent & settings, settings
-- 
2.56.1

