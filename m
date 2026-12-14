Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269616;
	b=lXOU06oQE/eLuU6/K0Yy5vQAtA4QZG0eLXjErrRxllshH+GQQEidDYPEMHC85thNdaKL
	 yV9FXu6yFANxTOIzRVqM2OK5sR/SXO065ZxfA6QFWdqqDOMaNmkAupl6g1pcb0j/Hj0Uj
	 cLyTsiUNHak7/ieqLRDL+GLYW2KPw1toFOFidX4uSgz9eh4EeK7eHKmvbnYaeyKYv954i
	 nQ3rwY30b/ZBNbkzp0dlxF16Uvo1G8+SJhCBKLN7S4T2pmaSKQi+0dulWhidwr8sSMKnx
	 YdUECzhls2aebPM4gL0btPF6Zqt5mc6LU7uuJR7DZv/orudK0E+Gxd1ynHC/+Y0duQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QWV3MxdDwRZwyGrgcjc0O0AQK7jKyJP5YuoxM5Rqj5c=;
	b=ijpldobk54ontwp552D+Ctv1KfSQvQQI7zoaYHCa8Ti+FqzS0o4CgiyNxXQuX7F/rs9b
	 eVHR3bgG2IId7BIi7/PdfJYC1adh4YvG/9asmnCI3dZIpcXNnpfekBiOyShKqIM32Kwuz
	 JtHVKX6IvK8t355TIpZCRpG2BzSQChM3JXM+59KzpcuYdie2d5XFyB/OkSdDKlENfeTVI
	 65ZDpH9pyQqsBfihDNsKDVwj93AHvsYkhaFEErGqjMshGxoEU+VqTYj1OcMtAgJc1auRz
	 905YG1Ri7HC0qZKktaIcqWQzTi05RpKsOb3xmMEDXC6CqQe/GSTG+eLCfPIiDvbESLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=InqA0IhC;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362EA606A33C
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362EA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=InqA0IhC
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2b25786d9so2017040137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269615; x=1797874415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QWV3MxdDwRZwyGrgcjc0O0AQK7jKyJP5YuoxM5Rqj5c=;
        b=InqA0IhCqzho61MhUJxEKTAek0WIGL83CGK5HBdaovqpto1geVWPNd9kfa3PRJKItL
         gTYGMCoJGLgMaiK5/EP3pxz5VLX/YuKPz7x4XOZRuQwfzrMW3kyuA6kK2NuJq+u/WIO4
         Xwqq+m/wOfparU2Q2NwWlckJ2M9iTWDVGzpVS9JKT32PJZKG+PLdV+NivbBQu11C81+1
         uYdPISVUbcbAPCkeVGBhOo8YiUl9lootfy35jL8gUvV1k1A32MPELRblJngr+4iTquuX
         67UH+dVsjDjvgjDtyIUO5WXynMAklpCkoP2Ld6+NFZXIsHnhXjvSLYFHv2/qnE/ecCmn
         TJRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269615; x=1797874415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QWV3MxdDwRZwyGrgcjc0O0AQK7jKyJP5YuoxM5Rqj5c=;
        b=XuS2w+/hO1zctMdHtEV+GU0ZFcPGPrrUoiGsPhOxJtRSbwjArjDZQf31E/+aHVkdZw
         h0BctyHs44Ej6YvzNEJsjhXaCFAojeZJksHp2d+xQXYlldKJU4zuBTpJNYkJtU1jYgA4
         uhSfoVtH91EE+VCe2k+5RZl8RHsw7etdLpShWo4AGUpIa9AmX4glwFxzz8FvbNGkoUHF
         V8e4aS8Rt5hvASQhFwZ/w45RV3YkvjsmnxKYrfSQEGfNA+4xGtZ5v2WQvdC7IH+7OS5u
         ZNqBiKW0CslUfE0c6l3gP65f8Nnz/rUyDxNIfpMINZy50yBepGoGRDCALj3gJw9cYBEO
         omdw==
X-Gm-Message-State: AB4q+uEH7e6fzCRdRGNpuf5yvxinRWGikfmc4v7UsIOmnPu/7JxK3E14
	yYXDTOJxPO6pDpfsr1LkDYzfFivun9JJn8lsmJ23Scj0zCT6YH+aeZC+RrXsbkbQ
X-Gm-Gg: AZFdTZf9Nk0t0J0wpHpICUZ647iXcbk7H+e1AsZj5Xn7Y6VXp+an2ENerdkZAD5TW8b
	G8PoSsl2pUyTS9clAwNflMy+PKDRyZyHYsqnL2ayyuaKVR62pXIk1/WLvyWK9YwjZDyoLOxOFcI
	BlNBDcruEe5vGZ+G82R9seOgtjt9cCBqaMFPkZM7W3521Z9+8Q1UEq3tp/k6eHOrKXrqFxoG5SO
	dlt75hKW05WUba9G+SDjT7AC2nSWiU8S22V/987gzysNJ5iar2kZrmIOkUr5m4HZo5/Uo7RjMjL
	pEaU5alzzeHAYbE9jSun11J/TozQ/gui03+4Ap4NTZgbFgoqn3zUiFV5ezQLS/g5t/IlmpCu4yW
	1tQDxz4ILU4I9ZlrdzSDS77rLSVM9Nv43mr1ptTFHS+OCy6RcdCB1/tmJ1TUEhXYFAYL603b3kz
	0KbrcFzW1f5A7iaIHlsWhwoBNLblRHIzLIbTy1scPEgBaZADtsPAeWHscg1TmIUegBqjD2HISM0
	cyyRxvjZTTmKQRS4MWvows8wm5vDnAga3AJSW4Q6wDn3d7CYGX9yzEkW9RWyG/W0YVLwurm1SNL
	5iPXPjPftO/sLwA/3boFs4E4OA5bVcPnz5trTjt6XGMa0lOkwsEhqSPPnQxZNz+KWm/P32BPMfw
	Ykng6zMOIUYG9AhtX+n3qtPanz62l40KWZx6rGlTLbjexkUus6b4IGBE=
X-Received: by 2002:a05:6102:3712:b0:7da:da85:dd9f with SMTP id ada2fe7eead31-7db8dc568ffmr3669424137.4.1797269615222;
        Mon, 14 Dec 2026 09:33:35 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.34
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 36/39] test: functional: add unicast with inquiry test
Date: Mon, 14 Dec 2026 12:32:51 -0500
Message-ID: <20261214173255.1070867-37-luiz.dentz@gmail.com>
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

This adds test_bap_unicast_inquiry, checking a unicast stream of an
initiator also using BR/EDR stays active while it inquires for a third
host, or while it is discoverable and found by it.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 49 +++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index bb5eb1835c0a..e9fb5b963883 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1954,3 +1954,52 @@ def test_bap_broadcast_restart(hosts, restart_bluetoothd, source_script, num_bis
 def test_bap_broadcast_restart_two_sinks(hosts, restart_bluetoothd):
     """Two sinks synchronized to the same BIS both lose it."""
     broadcast_restart(hosts, restart_bluetoothd, "broadcast-source.bt", 1)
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

