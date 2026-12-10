Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937149;
	b=dYYlQ7T8BeW/9FTe0fqM0UdBGx+Zn39bxPwSXorM0KSbae9OTpBuML0Hml1kgSzXLidt
	 +Ry/59KK9xGSYxi8sytpB2N7urQLE19WsIa0o7MzAr0goeUpGd/Ajt2IdcdgLn5hu6SDq
	 gFCxrevAnmCfLhsHt2oScL5diMJBuj5rjmDQOIk4ub2S5SoRG1ZIVl/eBhcKF2s1mlhzQ
	 tvubmfM466vzyCq6kY84G1Y74O1P26N7RclImJEWtqFKiywv5XOrCNkOLeIjbktI5MZzo
	 83lyDMWfWKTlZnPyCxajJpuvr8USAdOhKvj5/CktPGhv6rLQdHEoUCMR9s9EjrB+0vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
	b=MQJROQsIOK7mEG7efbohK0DGFOXtwIcOrZxXcmkMolOurfxdPFGTJuDfi1J26pJfeLXI
	 hDn9XOzUcUo4rTbxtn5khSsm3o3Dq7Rwtojft2+V48zQlOYzyhyRpCn6Hki6VOg07ShCl
	 q7YqYBmnIofS02gVfx1NGjgNeKYVMGzb+O3zTs/TI9pa1ycV4qe/GZ5IdQkl6qHdem7Gb
	 BsZKuxhAK1ZB/P/JLDLB6M1nMTrYO/Vq9HlfdXvXStBR7gfShzUGpU+ZHQaBANYQoQgTK
	 rU2iTD1gZNbr8T/weWUyvBW+7KEWJAISGQCutpcnJExhuWmDgvarxE2om+GnsLYBekw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGIzousl;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838C0606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838C0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGIzousl
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso161552e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937148; x=1797541948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
        b=lGIzouslctUn2e0AyMadHStswPPEGD0h/3jy/dzwpOB+w9lfPXQKAg0aX5YrcgKG2H
         GaJ3vIBTEJ4cAHyCEp6ynbZgTC7aiF83plE4yonzk4JDeSxSz1e8ipgGyhXpso6/35QM
         wiEW+rOrGm3J/fXe9UisLvcXENhA9wYD99xXapGjZtl7l2Wt3T066GnvfJnCxcJgj65p
         oEpJMD9f7Fh8ktan8SmSs75yXP8low7mIa4I9j6Rnju8rjw+B+VHLxmGsK0jwop7XVCa
         vzmQ9gid+T+vVjVEFGFRbRYcZfRJSm++4vRAbVnrlDiZqDNGR+B0MXHpbtvNJEMLxZ1S
         sgxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937148; x=1797541948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
        b=2ZOc7vuxPpGjgsi5qIqb3qKoI+i7J9i17iX0oIPzB7NqdKDBsEkgN40XcQuYiLoQw4
         cbyOgUxO2CZSY5ngYMFB82P819q6IREV7FJDNnAf8KRGowzIjla6IitS8vwePylm38vc
         H+uBU5eZSGAUV2+bbGhUfGfpZltpRSygqsiMKW9xhnrwYaXcSwi5vkit0d+/lJ7nvIDE
         a3l5W4mORMeIVxzJX0sm5zjYosnKEX7BfQ3TStOlEwtduxkou69XfXt1l2pSkCTxFTpe
         Ln84Eo4FLUxdBHmXs+LEKmXzxvrecKSbzy3XZLVBiaQwjz0NgdIZRKSV2WiTaXSgIMCU
         ywGQ==
X-Gm-Message-State: AB4q+uHNo5c/+zz/nOWEORF3QcGqae6UuZjNqRYXzsZlj3ZfrHwTVZAr
	9I6l4E4X8l8EAmC0w01oEg0/Va633xBjG/fPROzST+DLzD7yI4ft2DvXOUpPr0O/
X-Gm-Gg: AZFdTZcpIzPAQ1wjJIUSX9KhY6wXWHRvQhqLkLOhTSG7xDRiq10DvYi9cYKJ9Rxs6PE
	Q1wShP1E4MtNmPgGO+yvg1OYwUZnqEIelqRSr/FrmDv/QP09Jk3xYvaZ6AmYJojAFA9Wm9miJXX
	sgo7C9Jy5SRwhfO3rzwlHRFDzSqgB8ZwqwGVc14DxMo3OOJEnvZ57eKuKkXdNoHyEX3/j9VPC+m
	Gfbo2TtBz015fw5fBUmvwaqXW7TRVj3N182oHv4zjSfBrVP8eS/gwPWaz95PRHtCpH4XCLybJtl
	UvF3kddBJXs0qgA+Kf0vIKg/MeIVLQkJZR2euKv+aufwFjYj+DphiM28zz4c14/xIZABFrQXc8C
	cNAh+rufaj6OKdHh1ahOV/MBP4qU32aS4OR1OsNJFjdca7Azas/7bvRcT2ZLsiRYyyj80yBMwqF
	5SNRQNVCR3x1t3FX9d6Mjb22nihaLK0KwIscA+FyEBlIHpiamkkzw4fKRyZDabLWV6moScRTBEU
	5Nsqkw2vuAiQCV+Ed848ubleLFsPYCM++Ygmh2a5GFRhg5NoCUvuyWQDv0SdZ+u6Q5GM4nOph14
	/zyvbTsG6Usl9F9x06kiBpqhwLfpvidARb48PqEwdQYxl5/FJZQp6LKhqa7lvOV9ekqKnwCW0nS
	eJcThQa44k/NzvLX3cOaMG1Zv/HSz7PBuJdEZVjun7zOEjxU17ascVfg=
X-Received: by 2002:a05:6122:420f:b0:5ee:415e:3f41 with SMTP id 71dfb90a1353d-5f0675d8588mr655666e0c.7.1796937148545;
        Thu, 10 Dec 2026 13:12:28 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.27
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:28 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 37/39] doc/functional-gap: Document controller mode test case
Date: Thu, 10 Dec 2026 16:11:45 -0500
Message-ID: <20261210211148.3821870-38-luiz.dentz@gmail.com>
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

Describe the controller being configured in the mode ControllerMode sets
even if it was left powered in another one.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-gap.rst | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/doc/functional-gap.rst b/doc/functional-gap.rst
index 28ff371adfd3..acb6b9732d49 100644
--- a/doc/functional-gap.rst
+++ b/doc/functional-gap.rst
@@ -255,3 +255,22 @@ test_gap_rfcomm_power_cycle
 
 :Notes: As for test_gap_discoverable_power_cycle, the controller is
 	turned off with ``power off`` rather than **rfkill(8)**.
+
+test_gap_controller_mode[dual|bredr|le]
+---------------------------------------
+
+:Setup: One host, running `bluetoothd` with ``ControllerMode`` set to
+	the parameter, and `bluetoothctl`. As for every test, the controller
+	is powered on before `bluetoothd` starts, and may have been left in
+	another mode by a previous test.
+
+:Steps: ``mgmt.info``.
+
+:Expected: The current settings include ``br/edr`` and ``le`` with
+	``dual``, ``br/edr`` and not ``le`` with ``bredr``, and ``le`` and
+	not ``br/edr`` with ``le``.
+
+:Notes: BR/EDR can only be enabled or disabled while the controller is
+	powered off, so `bluetoothd` has to power it off to switch the
+	mode, which it did not do, leaving the controller in the mode it was
+	found in, e.g. BR/EDR enabled with ``ControllerMode = le``.
-- 
2.56.1

