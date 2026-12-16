Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436475;
	b=nhmfAJG0If60k3GXzTHzXADVSV4oThxtVyF8fGTJBZIGp1G5NSp0uvKMDWC54T0iBiw8
	 Es4fpinRfbqeC01csztwrhPrcIvvuYMlt1PV20hxSGJQ97hEmKw/MB9nG5nMnJCHAxSxx
	 GGSSJDtob40ZI/Q2+9+c1ZgEQYXNtWYb5yUyBU4x1E4v2iEz3moOlPYy/PalTLQSUnpVA
	 AsB6p5fmnx2ni/gtWinwBpkTZqxVsqmghzh49vYZ2aTz77pNbfi0ywleX3uylMiYV2Htw
	 UNhV2ci3+0TxHQ6AA3AVIetvM8YLlw/XrJw+bjQ1/r7kcTSbdoJtMjdehU8S+Ik6l7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=33P2EfgdqhiQ6ZTcqJ0yrGxp9B5V5ce0fR/9ubMhsHg=;
	b=1oqhL/BrmZUeIh5jH6gYegHpAXX9Vx4+rx0bquy1meneMhYkj0RBJd1zAQBt7JVikiLT
	 Mw/6T2z1/pGtFvQMJHXNI+52fiOtysadGtJ3W74IAPqPG8m3k3lv31XkR6MQbVN1NTScA
	 57CEHrOk0a9/oqMs6W0RmdeOJww4yYLP3N3ljQ9fnyYv4A6BtmQ8u5wjL9XkEv5YYgQrF
	 Sj421n8UPXYjc/E9HftPjIlrtpxVlM3UOvvd9KaCCPCqlwJqAKsVtwY4J74de0sEd94R4
	 MzYByWTJmoUqJXui5RSaps8wlgtBSrphN80c578zQTiIkYw1sHj+jtsCphybC/a8M+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXVBp5il;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18232606A324
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18232606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXVBp5il
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db1b2b94b7so427054137.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436474; x=1798041274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=33P2EfgdqhiQ6ZTcqJ0yrGxp9B5V5ce0fR/9ubMhsHg=;
        b=vXVBp5iltaqARnh3cd2VvwJBhnCE9JxyzBcBLZl8TmlepppWhTKavyhubPTEhtBKy+
         OhjI+TwgeuYyVUidXaN7MqWOshNhWBJnb2TRklpE+fXGXy3PYE1um2Et9w3wY4kzuECH
         FvGvpJtHoq4Aplnj7EcVaahBxb6WI/p1ZAiCKXoXjzmrgbZyFqlC3pSG5Wh7tM5Ym/aE
         WCrRTowhcxztqUpempkhxMc3AyEyaWCgsFQaIWKDqSK1Qi2ljT4BpDzJ7qcnUny2qbkw
         WhGOPUMRXLx1NdnNcuKWTYAEHfRkcLpNClm20ghNukNJJDQjCZTh7BbfhOXmPiNCntsb
         yLpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436474; x=1798041274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=33P2EfgdqhiQ6ZTcqJ0yrGxp9B5V5ce0fR/9ubMhsHg=;
        b=HDsQ1HmWaAXjM5DvsVKqITy7w/CWtDy44jsfRbAeLNQV24ThH/TAZqk/TKlgE4zoE9
         A/ekeGqEJml+mtNHUSy5jtkb4hvZKuuwTF5et2Qfyltby9n/m5w+84PRmDtcShvKy3IH
         Orh5MbPnTcI+wLt0ZmgNileehTUieR8gdh3EoaRS7hLAGUxhWVQu2oRvfrE3ligob56l
         GPmUKCPktgwFx/SGbPxdobkf35pb3g+lFJ4QYMmnpL3BpIFFg8j3hyQbYe/nYsoE5DVf
         D86RaATzpANgi7fAWzQb4b3QsyJzr1O3YJByru5u8Os+71kUvdPu5AXhNC9uA6wYxO+p
         Nqyw==
X-Gm-Message-State: AB4q+uEx3bzzj6/Lp74WTLbpe0u6kiMkqfjlSpSUxMoCXc0OwZt2XIRo
	ZaH0Rfw15JYGCkhWX9DFQ9WGzyjrltIWdfz5pnjpqhMWjWGI/j+VQtHujG0dxrHK
X-Gm-Gg: AZFdTZdIFNaKkMCZ8Se15xYyD/s9Gd424pmzceSNj+g6S+Fqj8RP8OiUwyCFi7nN1qb
	Z/UOBIXqx6SGMH8fJF2d16m3P6iWhmqGCfPhlTgN2J+7L/bRDBEOU6x/sjHvRBc9taC909nRk2/
	2kmAqV65GquKDnfDQkhtM1yjohRSsEa4BK7m3zxYydHfHCyNJIo3LM94NgLhJl6v74Jq0DVzou9
	JrrtWB2LVLMdDLBnFL/sDhtQ5GzdWi7lPG4nyz3OU4pkVsRT+3uwM/AW+w0hAhWfNpHwRoGUFkX
	NJXfQpmfSi4vzpxpo9L9eYLzaD9xy3Iy5hExR+03t6FC/5bxPUacuNKv2yNzR67dap+htXwcy1x
	c5DJDwPd6sNTWnxXPVfSRQ8KaTHC6SapO7k+NSWax/BqEKw9DeYlGJGSgimsIPuaZ/bSof34vQy
	t8QikMon5gzRcYrOPSGfaWUDU9mDXZvY5mNS6EniKoOpJ6NCgvjd2l5aJYB4lP0kYl1yoHduBNC
	o6Yo//NtDQ/YcdQV/0WqsbCohN/SSggSm7RxCMZXu05WgKCyTeWbQ/QC8QHE8yWgNlYVkT/9OM1
	g+i8Y1LvjzJ6ODiQifcdQ6fsRJxAAjXDs8v4HhkskPCnGnhv4GZ/VVhipc/Qy+rF1F/1Vgz+mgs
	Gsr46Kcrq1TF6mDFOz1nj+zxxafyXecyVQr1NPsI9627Rg3O/OFHb5HicP8+zI0x6cdzx+CUCYW
	xvOw==
X-Received: by 2002:a05:6102:158b:b0:7db:c2bf:368d with SMTP id ada2fe7eead31-7dbd249548emr931756137.6.1797436473802;
        Wed, 16 Dec 2026 07:54:33 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.33
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:33 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 13/15] test: functional: add power cycling with BAP sets
Date: Wed, 16 Dec 2026 10:54:11 -0500
Message-ID: <20261216155413.91596-14-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216155413.91596-1-luiz.dentz@gmail.com>
References: <20261216155413.91596-1-luiz.dentz@gmail.com>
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

Check that both members reconnect and the initiator can reacquire the
streams with the same QoS and channel assignments. Cover stereo music
at 24 and 48 kHz and a 32 kHz SMONO call.

Assisted-by: OpenCode:gpt-6.3-astra
---
 client/scripts/bap-source-lc3.bt |   5 ++
 test/functional/test_bap.py      | 100 ++++++++++++++++++++++++++++---
 2 files changed, 98 insertions(+), 7 deletions(-)

diff --git a/client/scripts/bap-source-lc3.bt b/client/scripts/bap-source-lc3.bt
index 8bd03044af6c..cf45f628af3b 100644
--- a/client/scripts/bap-source-lc3.bt
+++ b/client/scripts/bap-source-lc3.bt
@@ -26,6 +26,11 @@ a
 # endpoint.config /org/bluez/hci0/dev_xx_xx_xx_xx_xx_xx/pac_sink0 \
 #	/local/endpoint/ep0 16_2_1
 #
+# For automatic configuration of both members of a coordinated set,
+# select a preset before pairing, e.g. one of:
+# endpoint.presets /local/endpoint/ep0 48_3_2
+# endpoint.presets /local/endpoint/ep0 24_2_2
+#
 # A stream is created per audio location, each with its own CIS in the
 # same CIG, and all of the transports have to be acquired, as the CIS
 # are only created once every CIS of the CIG is ready:
diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 3be77e3e5318..c4ddf9860cec 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1954,8 +1954,15 @@ smono_set_host_config = host_config(
 )
 
 
-@smono_set_host_config
-def test_bap_unicast_smono_8ii(hosts, smono_preset):
+def check_smono_set(left, right, preset):
+    members = [
+        (left, acceptor_transports(left, 2)),
+        (right, acceptor_transports(right, 1)),
+    ]
+    check_smono(members, preset)
+
+
+def stream_smono_set(hosts, smono_preset):
     host0, host1, host2 = hosts
 
     initiator = start_smono_initiator(host0, smono_preset)
@@ -1975,12 +1982,14 @@ def test_bap_unicast_smono_8ii(hosts, smono_preset):
     )
     transports = [m[0].decode("utf-8") for m in groups[3:]]
 
-    check_smono(
-        [(left, acceptor_transports(left, 2)), (right, acceptor_transports(right, 1))],
-        smono_preset,
-    )
-
+    check_smono_set(left, right, smono_preset)
     acquire_all(initiator, transports, cis=2)
+    return initiator, left, right, transports
+
+
+@smono_set_host_config
+def test_bap_unicast_smono_8ii(hosts, smono_preset):
+    stream_smono_set(hosts, smono_preset)
 
 
 #
@@ -2099,6 +2108,83 @@ def test_bap_unicast_power_cycle(unicast_hosts):
     acquire_all(initiator, transports, cis=2)
 
 
+SET_PRESETS = {"48_3_2": (7500, 90, 75), "24_2_2": (10000, 60, 95)}
+
+
+def acquire_set(initiator, paths, preset):
+    """Check the channels and negotiated QoS of an AC 6(ii) set."""
+    interval, sdu, latency = SET_PRESETS[preset]
+    expected = {
+        "QoS.Interval": interval,
+        "QoS.SDU": sdu,
+        "QoS.Latency": latency,
+        "QoS.Retransmissions": 13,
+    }
+
+    left, right = [show_transport(initiator, path) for path in paths]
+    assert left["QoS.CIG"] == right["QoS.CIG"]
+    assert left["QoS.CIS"] != right["QoS.CIS"]
+    for channel, props in enumerate((left, right), 1):
+        assert location(props) == channel, props
+        assert qos_values(props, expected) == expected, props
+
+    acquire_all(initiator, paths, cis=2)
+
+
+def stream_set(host0, host1, host2, preset):
+    initiator, left, right = start_set(host0, host1, host2)
+    initiator.send(f"endpoint.presets /local/endpoint/ep0 {preset}\n")
+    groups = pair_set(host0, host1, host2, initiator, left, right)
+    paths = [m[0].decode("utf-8") for m in groups[3:5]]
+    acquire_set(initiator, paths, preset)
+    return initiator, left, right, paths
+
+
+def cycle_set(hosts, initiator, left, right, paths):
+    """Return the reconfigured transports in the original channel order."""
+    host0, host1, host2 = hosts
+
+    initiator.send("power off\n")
+    expect_all(
+        initiator,
+        [f"Controller {host0.bdaddr.upper()} Powered: no"]
+        + [rf"DEL[^\r\n]*\] Transport {path}" for path in paths],
+    )
+    for member in (left, right):
+        expect_all(member, [f"Device {host0.bdaddr.upper()} Connected: no"])
+
+    # Both members reconnect without another pair or connect command.
+    members = (host1, host2)
+    patterns = [CONFIGURED + TRANSPORT.format(dev_addr(h)) for h in members]
+    if any("/pac_source" in path for path in paths):
+        patterns.append(CONFIGURED + SOURCE_TRANSPORT.format(dev_addr(host1)))
+
+    initiator.send("power on\n")
+    groups = expect_all(
+        initiator,
+        [f"Controller {host0.bdaddr.upper()} Powered: yes"]
+        + [f"Device {h.bdaddr.upper()} Connected: yes" for h in members]
+        + patterns,
+    )
+    return [m[0].decode("utf-8") for m in groups[3:]]
+
+
+@set_host_config
+@pytest.mark.parametrize("preset", list(SET_PRESETS))
+def test_bap_unicast_set_power_cycle(hosts, preset):
+    initiator, left, right, paths = stream_set(*hosts, preset)
+    paths = cycle_set(hosts, initiator, left, right, paths)
+    acquire_set(initiator, paths, preset)
+
+
+@smono_set_host_config
+def test_bap_unicast_smono_power_cycle(hosts):
+    initiator, left, right, paths = stream_smono_set(hosts, "32_1_1")
+    paths = cycle_set(hosts, initiator, left, right, paths)
+    check_smono_set(left, right, "32_1_1")
+    acquire_all(initiator, paths, cis=2)
+
+
 def broadcast_restart(hosts, restart_bluetoothd, source_script, num_bis):
     """
     Each sink syncs to the first BIS of the broadcast, then the stack of
-- 
2.56.1

