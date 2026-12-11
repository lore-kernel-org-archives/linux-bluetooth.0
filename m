Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005901;
	b=CT62I8vbgsjEUCcm2twwY42Y+OEWFDVRSVMS5Uf8Cd/vR4jI4k7Bw2c5rQ569HnyPc01
	 VJef1hsYPxM+aXpBtJdOOVtoXXd3dg7fGP59V5rSF6/ZtPFBEZ0rGg86vv1VbkeDDC3Di
	 MbWZqU54lJRyWcrz3t+D0Zqqu9WGTypyI6vNx0QmRuO7WDNYq7Qm7PVSBAAg+WhWyXnJW
	 VGDbOQ2NiJko40eutpCYdmhULNMEfcOKNKE2+Fo2RHWf6seQj6jQypXtkv5JybQ4nwRop
	 /o2WUwa9ou0l9DhE7A7yDBcnXLFkv10k4y4dSClk7YOevRZZNYUjIyfqmW9YpnnsqoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Nfn50KufTMFlXUm9KEoL47RoqCffxCh26PiUyKMMq0=;
	b=fkcWwlOfQ1DFgEJUEJ8wgnyp9LQcIpdRHVVbDq0PJiQR6viiKj+BS7NeWysZ1x2u/6RT
	 8Y4YzQVCs4oNQMZPoMBPgV0GQjjyqg6t6uYhKLhCr0KUIGKfsWW9/DkiyeMRW1nrl2Oc1
	 Tny862J0JbSWgjdgYV5rZSUbT0yMoUFqCYGV8dX6LD+JE5E3X67npZGEycm2ZmCpLf10t
	 hMCgaBUXe01jIgqUmlUwtf5VdOF2PdL9EugUXonQiQSbCQKptZSzV3pk6W/2sHSBlTpAM
	 zzuQDekajCW3IB7/pybZwVueYkUnwjXLTNoyyz/xME7ju8y2GFFkogQ2SXqL239cGcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wgv+ob+L;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252C9606A690
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 252C9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wgv+ob+L
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-9906034086cso301512241.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005900; x=1797610700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9Nfn50KufTMFlXUm9KEoL47RoqCffxCh26PiUyKMMq0=;
        b=Wgv+ob+La9P+mwvGvyAIDwYN+I5G7G/K70WBehK3cmKBjehpQxHL+sN2/ZH3jYRmpZ
         iKNPU8i2rdsMlJsmlQoM8t4fH3nLUBHrtjatZMsWrelvuSzL0Bljq8ituilN6qASuDWg
         bV5F11WtKyrSRlcPQKB83/hJmleDonsxcsxzjmZ92dU1SvH0WjPvhFKWY/S8AGBoTDlW
         MwTiXuYsVi9MjN9frYQJdlI0NmrPDyCuSp3FXAxf5e4u+nm6LUFoWMZdS5TEmFiWNC7C
         gRsGdowZM5kSm3sQAzEBkF1pigvZJW2RPTj1oselP/q1hnPPZFkcUJDnAyx6v3xf4o68
         nwWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005900; x=1797610700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9Nfn50KufTMFlXUm9KEoL47RoqCffxCh26PiUyKMMq0=;
        b=cbk0aJiVkAFgHjNokl20VDLhUtLJbeRVBb6dwTYE471htYgtnWLGj+xfVk49pOuAxN
         lPZ3d2IZJm1rvA0icK2VTGili5AyKV992MB+1tUVkJpuGRCayn4qA/5gTVVAxZ7gQ70A
         z2PUtPC8o5ix/H8FeWI+pXhxEVHZHH+EHiHi+Ihgz67DmHE3ZVoP/dFLwBWkba9z3BgJ
         6B+6ZAngaDdgowTum4nubwNTcVPvtLyfkEa9NJS7Ztb5+hB7R7+4b/YciKuIv+1+23P+
         lnqQRwydzPUXMuPZYgWa1Xd/sDbPHjJ/2tTQLvr2dkDhyY385XR+Wn2c9m+0QPgHL1Ep
         Q5aQ==
X-Gm-Message-State: AB4q+uGQcUCbKge8e4+8ygti37qee+ljFq8DSeCh5Cywcie5EtrTJV36
	Payx5wQX/sPzmyQFm6ln9wnjLBVV1pWRRxD889Wqo8mAiRZYfE1YS7XWCWjt+9V7
X-Gm-Gg: AZFdTZd4/a/Z/mmBr9AK9ueGH/BKVAgI1wG0subJH/U5IdvVMRqxRViQmE4xTIW3zIa
	7T2su3sh1nAjS7CQ2SrnW6J7BXHtc82Njqwzu9PyMI7hqCzZ1q8C9Y22qIFmUTbWC8j5C7/yD1i
	QKS5IYx9g7LpZrmoiRFLE7JhVAOmqp/MhM+qG+xLdpwbHQvdBFnkO+TS8sjjaHRor+pAJySeb2R
	dkO2zNQAJwDP4aTypjLrETWH57MotvKnIIR7PzTHPmybL14YnfLfrMHEQzuD2Q26xRpNcKKj4Nl
	70isdbaIv0BipTp0aztEhoFeAEZFJ/EA9k86sCBvTxpudsnWaPqg8adAjRIQ+2cB0Lp54SUBT9s
	VIgUF7ap+0/MuyTgs9yXzEhrzk8dgdzw/37CYJy5B3PQ7pjs7WSZrZpAFftKBjCwCUbbDkZh9O0
	edb7/Ly6xmoJ0FI0yCrSnmq42pmw+yPMuRlWXvDfNP5+mLmmdQp5uKXit4sp6e6noSPYcxshl03
	Ye96QmgVqg/tbCG+OmqQW63L575F4GaTvXQsU7sfwk+vp6tk8ORbkmZBXiUXj1d0l5xYuXxBZqd
	h8UCVrBrCucrUuLk17jIS0LxwARfplTLsJuSuhINKeD00YszTy9N5Bmxuy6RADn3wxVyTj7EDR7
	pn+gj2ZpxQzqCaianCzXnbeGNx6CeCssBrQhvTh7bR3o26YCVggFL3rE=
X-Received: by 2002:a05:6102:5816:b0:7d2:75bf:2fd6 with SMTP id ada2fe7eead31-7db7312fde5mr2442273137.18.1797005899904;
        Fri, 11 Dec 2026 08:18:19 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.19
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:19 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 34/39] test: functional: add broadcast restart test
Date: Fri, 11 Dec 2026 11:17:38 -0500
Message-ID: <20261211161743.4125097-35-luiz.dentz@gmail.com>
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

This adds test_bap_broadcast_restart, restarting bluetoothd of the
broadcast source and checking the sink loses the BIG and synchronizes
again once broadcasting resumes.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 44 +++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index e0034d9155f0..ba6706670423 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1886,3 +1886,47 @@ def test_bap_unicast_power_cycle(unicast_hosts):
 
     transports = list(expect_transports(initiator, configured=True))
     acquire_all(initiator, transports, cis=2)
+
+
+@host_config(
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+)
+@pytest.mark.parametrize(
+    "source_script, num_bis",
+    [("broadcast-source.bt", 1), ("broadcast-source-ac13.bt", 2)],
+    ids=["1bis", "2bis-select-1"],
+)
+def test_bap_broadcast_restart(hosts, restart_bluetoothd, source_script, num_bis):
+    source_host, sink_host = hosts
+
+    def sync(sink):
+        """Sync to the first BIS only, returning all the transports."""
+        transports = []
+        for bis in range(1, num_bis + 1):
+            _, m = sink.expect(CONFIGURED + BIS_TRANSPORT.format(bis))
+            transports.append(m[0].decode("utf-8"))
+
+        sink.send(f"transport.select {transports[0]}\n")
+        sink.expect(r"Enter bcode\[value/no\]:")
+        sink.send(f"{BCAST_CODE}\n")
+        expect_all(sink, [ACQUIRED, f"Transport {transports[0]} State: active"])
+
+        return transports
+
+    source, sink = start_broadcast(hosts, source_script)
+    transports = sync(sink)
+
+    # Restart the stack of the source: the broadcast stops, so the sink
+    # loses the BIG and its transports go away, including those that
+    # were not selected
+    restart_bluetoothd(source_host)
+    expect_all(sink, [rf"DEL[^\r\n]*\] Transport {t}" for t in transports])
+
+    # The endpoint of bluetoothctl is gone with the daemon, so it is
+    # started again to broadcast, and the sink, still scanning, syncs to it
+    source.close()
+    source = start_bluetoothctl(source_host, source_script)
+    source.expect(ACQUIRED)
+
+    sync(sink)
-- 
2.56.1

