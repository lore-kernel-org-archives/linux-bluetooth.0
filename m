Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614714;
	b=qiYzZHH95QSgSRrnIMkraycTlqYcSiL3boQb3chJmfuQqT+aibr7/WqmopNZYs3vKis0
	 1KYBdXt9juwcK6DVp1rpG8A0iCAjZj3ysqMcztPakdTsxd84u+YRfYSlMuIWJOInnQCj8
	 xi1edFaa5z4HMEP8x/jlTIF0+ks/4h+rR1NhuLinjvbuUgfgtJ1u38QUc14GGx5iIQDkV
	 2iRZQ22PxlN89aq7Lgbzgy/0WCcUdONseq+/9OLoHLbxpPDtS3FYBkGxNeK0twUdZoOXr
	 tU+W97RcFDOl8FewDtWaoniomuWqom1bTay7cL709vwoV6JafZU3oo/avMT1PTGJcYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsLjF/bn8nTyudH6wWozdqyyk9GrR0MPLQL3Wzc4gog=;
	b=EE5+IQSoMbhlinG2bupVqmjWaOyTHofAa0vSKTIVe66+rsJeD7cIfNHox+W7Vz6NaUEq
	 TGnFgqZic9vqlF9Z4My5d/Lzijk7j5KFtuVEXUStD6sNvN9gqGd3dO9rB5+PFccWFwLhU
	 BPFSbxAfgw5q7iTyiC6LYOaBOgPa961Ss+YxCcqEeRiFaFvDH+ZElI9l/kNXxBkXXne5R
	 jFTX14oACRJu3+gdbZSa27HGZcFkvH8FEvmAeZqGboOakIBoMMRfNH55gZb3SDioNaWCu
	 +v2ezzAm/MeTnr+PClO0PRQRNaBLVR840CUC0hwjthfx2FtUPLVwaHd+jUayuOiVfRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyWW7lvV;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A60C606A334
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 17:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A60C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyWW7lvV
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso1296424241.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 09:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614713; x=1798219513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IsLjF/bn8nTyudH6wWozdqyyk9GrR0MPLQL3Wzc4gog=;
        b=dyWW7lvVQ9KiSDpEGN72YzbpdxG/clCsbvUSKQcCHEuBz29oN+BW0KJbQ91jusyFTs
         va654tzMfLVCAchq8lrNyxioP91/h9g0m39FZsyRQkBZYxR2fxk674KemTibLYd7sPsm
         A61OeLIr8jJ3YYgbje7E+nvP5MV+rgBshkgEZkr38alzNFnxFmmqwUshS3vNsRD60wNE
         PhQrOppnh69v2F6pr/0ji0VUu6o84TtHvJYMFbYuX2GMCzwVTkpul55tsoxx0rDWEAcB
         FI7QdTg4iDCs6/IzPpzfV+/CgLZj0Ut4sgMwoJu6LvytULqAUIjBVKLOMEo4JmLGcKoY
         adxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614713; x=1798219513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IsLjF/bn8nTyudH6wWozdqyyk9GrR0MPLQL3Wzc4gog=;
        b=GFRgwROK4xiLxW17lDAOFJT+Y1x/Yu/+50VLpWrpScEiPywt+flxGcMhSQa8T1zUEY
         HRtTAYnVXxo5dZ8/jBizQuqygLJDPrexwTmvG7FnrEihkcXkRErvI2hH+icPNNCzSnwv
         BKJl9blmQaBWodfcg36vWada5jI1aJGt5CRacKm4pmIOujTpUbny0v5SybZrDy10bwmJ
         CM/L6aAy/CvSbD+OzE8wv4k6Vpk4scxa6fGB8WNtgTVWje38XhcWCqUkJU+zLHpft2Vh
         dPMCnZvXMMYw8pBAO+qrutjQPw7r8h1OoqEB0kVW6NDES07S7Q47h4psc1/G3UA43YN+
         D8/Q==
X-Gm-Message-State: AB4q+uGx5E8i60RPSmCY5mDi/58KdFg01AhXmP9CbB8xIK9bhUJS22Kd
	+V9oMtug/jHP6vYsuenFdkoJDt6PWnE/oioyILkYnDt5bPqS3vfXas0CAO33IKS3L4Y=
X-Gm-Gg: AZFdTZdRhcZWY7eMam2DJvLuMovYjtU1SGPzdCPecJZGjxjptQMZfsCU1FcUUeYry7W
	/9gHQVAFJneCAoG0VBG/sUzOToQ4drZkYsuqMoVBKEHwkA33wIVT3W3hZ7kq0wI84gO3wY07edR
	qknUUL0vlkgKIlsyLgS3psH/0RJ1fhYRKa9xV7mwpeUbdO72JlLY6CIXkx0SGff1bLNHaZlnJGs
	NOBuyfiQDvI6opn8UTW9gekz+zrhItUAl4AHghErOj0zQVfPILCnr3ZDqA+HQtANGBoWUiUhJY7
	04qjDln8QbRTFR10V3/w4r3czC8QHOfVZIDVEz3UXuuK9bN3MuT5F5zXx6YOF8Hzr8I5xC6h7wd
	Mr+wyaXDptcXlDbq/VWECVY/iem+wgfFQqAOfjmsyn6ffV7pyf0J6OGv23Zg1xNQMF7UHMuTUur
	lJXYy4HBgdtbbNYpGSmXuXESbgcVc9dXaCrZuXrkdXz4enLvFhO+VaogUab466afwnLTgp2LOAi
	lkbof6P7ij8hiKy+tzod4MexLbFF0aKyxfA0Rmz3lQFoNDLgY2uKT1RyxcT+zHYWgPbE0IFPd5t
	ExP74Bnz1mYYvHmlZNfXhjePp0aFpi64HnJIN8rzPOpA1Tl8WvQ59l20QFogKfuBzxWR2xFjGua
	04v8NHJC5uaRtD+rPfjl5/yDiYMtphUKEkGVD3FnMwe1kelMVwI4NK0yySozNLN52gu6eKGBtQE
	jYpQ==
X-Received: by 2002:a05:6102:941:b0:7db:142f:23a5 with SMTP id ada2fe7eead31-7dd6c352274mr3219306137.33.1797614713165;
        Fri, 18 Dec 2026 09:25:13 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm3858860137.7.2026.12.18.09.25.12
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:25:12 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 1/5] doc/functional-bap: Document switching from CIS to BIS
Date: Fri, 18 Dec 2026 12:24:58 -0500
Message-ID: <20261218172502.2092634-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218172502.2092634-1-luiz.dentz@gmail.com>
References: <20261218172502.2092634-1-luiz.dentz@gmail.com>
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

Describe how to retain the bonds while switching a headband and
earbuds or two earbud pairs to a broadcast from the same source.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/functional-bap.rst | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index da2172a64ab0..bd864321bb89 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -829,6 +829,43 @@ Concurrent broadcast receivers
 	and can be reacquired after restart. Powering down the first set
 	removes its transports while the second set stays active.
 
+Switch from unicast to broadcast
+--------------------------------
+
+``test_bap_share_headband_earbuds`` uses one earbud pair and one
+headband. ``test_bap_share_two_earbud_pairs`` uses two distinct pairs.
+All hosts use the same controllers and retain their bonds throughout.
+
+:Setup: Use ``client/scripts/bap-share-source.bt`` on host0. For each
+	earbud pair use the left and right scripts and ranks from
+	`COORDINATED SET`_. Give both members of the second pair the SIRK
+	``F89C121D8F1B3A946F71E42AC5742086``. For the headband use
+	``bap-share-headband.bt``.
+
+:Steps:
+	1. Pair the first set as in `COORDINATED SET`_. Then start and
+	   pair the second set, or run ``advertise on`` on the headband
+	   and pair it with host0.
+	2. On host0 check each transport with ``transport.show``. Pass all
+	   paths together to ``transport.acquire``, then to
+	   ``transport.release`` once active.
+	3. On host0 run ``disconnect <address>`` for each peer. Leave the
+	   clients running. Use new `bluetoothctl` instances for broadcast.
+	4. On host0 run ``bap-share-broadcast.bt``. Pass both paths from
+	   ``SetConfiguration`` to ``transport.acquire``. Their numbers
+	   depend on the previous unicast sessions.
+	5. On the peers start the broadcast sinks and select their BIS as
+	   in `Concurrent broadcast receivers`_. On host0 check each peer
+	   with ``info <address>``.
+
+:Expected: Unicast uses a distinct CIS per device at 48_4_2. Each earbud
+	receives its own channel (120 octets) and the headband receives both
+	(240 octets). The interval is 10000 us, maximum latency 100 ms and
+	retransmission count 13. All streams become active and return to idle.
+	After disconnection the bonded peers discover the broadcast from the
+	same source and acquire the same channels on BIS 1 and 2. All peers
+	still report ``Bonded: yes``.
+
 TRUE WIRELESS BROADCAST
 =======================
 
-- 
2.56.1

