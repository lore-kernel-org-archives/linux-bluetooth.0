Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531650;
	b=R3M5oPyiw+RnoIDHITyRDHtI4nzMxi0W6CoiYKno7v/gKVeHhapfs3UHGOgY9GO5Jgj1
	 Ehe1Mevs4aZZZ0YX4TD6X9rnTw1AoIatZmTNLvhezHh4PuHlx2/xRKTsMH0ZZPOGSnBMp
	 VgLHYFVxXQ7Khu03xUYM1WlDQ/eIqkZITyVNSWWPlS4tM2zTzwFAPeJqJxB0br4QxZ81h
	 sskC6xb1Eea/kFiZfCxdlfd83EkpEaALHHBw9HfikmrgqgvI7uCqKnYg2dPB9qJ07MXar
	 PDT6c/PBB1LDpChIQbzpPk6IHLLUWFOHgM1UlGxz3+7R90Vdhg/ewVeiXa0TO3S7XVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B9UhEFUswdQYWog02N2ZnYz/TINebtUyVuqP/stvsjY=;
	b=aHGg8RCuXUPErN3iWVfhF+YN/dwcubQBIOtrKfZoJFZ1IUsiASWAwuo7Pwzr4gD8KqLS
	 NwbIDdRd90bQ1IoIjUnIZmxR6UcDc8ip4K1Rb4TsdPRSAQTw1mbBw7t3JPyO4geUu+CcF
	 GwmaX47i7zZ4axGFEAc2t651c7u7yAULIaox97+aY2Cytm7c6RsCoQ89D98AcTDz4Yw5/
	 nyST1EMcrYDgLJPGtGP0yMzCVfikOYYV8h+cOy6OG+8OgX4KUmMgOc0OvCTzIN+thGJG+
	 gEn7IRCET2HOlmfRC2YQ3QiD5aeIWwBVyUvd0NLUp0+ElSxo/6D9Pvt/CW1cfNHT2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPatsg7i;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C11B606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C11B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPatsg7i
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f0230648f1so371784e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531649; x=1798136449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=B9UhEFUswdQYWog02N2ZnYz/TINebtUyVuqP/stvsjY=;
        b=UPatsg7ibJNn03v1JKbMfkk5W3eDz/0ynHnBrgjS/jG2pYAB2RsO0jGHq5hPe1IL9C
         fvm8iT/lfFPoI+vT28lxyYh1OoCKOsFcYhsJgFW56CJ3IYujtVMqw6f64aAMnXNxRhch
         gOSsD0FB09zXjrPEL0eUyfOj/fhoy+Ij4lcK6RSSva3aQFy4X7iHQm4BbDPFI4nBxVRa
         VOjzDfKWlsutKI+Odw58xE90TqQn4QzmCYaZwi63Or36eNkejGEFwM8ZdtN1JwoEN/Gl
         /QPBpU1CgUqU+gDybOfQAa28wZtEMB1LMexz9ZRWgFe9CVIoyBjp86DaxRmCQY7PcuLK
         EwdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531649; x=1798136449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=B9UhEFUswdQYWog02N2ZnYz/TINebtUyVuqP/stvsjY=;
        b=ufs9ZOr0HtrqRhLJEt5VNYt+4gNgbG0wtIJd3CBb4GNzcfdROAiER7nXToEF+3QXn0
         nFU8eYo9x4IJQmggyMglgArUjMc+dFt2qgW6DWP6lqn94tE2sFU+eDD9k/cGIVXCiTbW
         kab7nl/pft4GXlrATb5SZ2olxDBphpGHkHNpLk9fkSvvz0gaelZwjUPo4Q/qoNODx9qa
         +QDnzyEqlvymodqzSi0uTmWLWZQBYmYRo5piJ8GbWNzNPJbOwkmsT0dOe0LtOaMfpXNL
         rXAjNIkgy5cvZubTeV7qnjLfJKw3kSH3Gi45FSAKvWzoJjO7QnfJqhjzqhUTd4A88kk3
         vAvQ==
X-Gm-Message-State: AB4q+uGf3o0XEZQr3tzeEwZV7d4i4aM4LKgGGEQkGO+kno+gcwMC4Kj/
	E8IwNbPD9r5ndRnvn3/KfRmvbuGTMUCRhSoclgtGX4TRz+NrAtOCb3g+Mol+6OAfXNc=
X-Gm-Gg: AZFdTZcrVNshQ3fz5fbiYdq9dJ3RTbt9ePXihcrsG71CqT9KrCqAhJw4clhZZMf4t6U
	aWlkf3IlHJubuieqkrASzM2R8STB39RNrYYzgwHMp+w0hh1WaPVLL1/SBERo8gs2Izj8SwBp49l
	BQkgTe+tHw9ZCp2iCs5IuHPHZ9xyEhSqj3R1x+gO66n9a1cAeFEsfja0PE0Bzj0/OBMmgqQoV/q
	e2qM0YnMccJduHunmozklwblrNqDMg3iqieL4xfiT/ocIcu2h53RGMe6B9NS3vynwkEqU0l20SJ
	r6U6QgANBIwj1nnwTlOvtEFcpWEsuPQXFERkpA9vy3rJuo7+1t/Zhm3RHjKvRYLBuQv2VqTbeXq
	96n2NFT+z9tdVI+8p6t20BRg9fRIS+FseLfKcDTG6mWRwetusUu2dVwYCP7NlNqn8c/nylAJjbq
	DJpVTM86Ak0cwxQRysONZwIos8a4L6S2LL7E4QLrC376jvXtKbzPUEVk/rL/wHsSqVKxFsCQtoD
	w8zPL0nAihueDyY8QpuAzXZhoS62GPJ7BHYMI3O2dhS4QU3y7wDsSY0A0p95W+2GbwuyP1J1X0W
	p4xy+z6IvLUp+nztkOxWWiKQ70ZkJjUi+5h3DZW8mzRKWJQmffEW/+WH+AVEJs00T8aExkemQV8
	VRSv9frq5P175tGkm9N2Nv2xWeiirX4dwcxL1L5P36q8+gUeRMEVAN7+9J9CytfW/FaFSxh2Hso
	pf
X-Received: by 2002:a05:6122:4894:b0:5f0:3f43:61a with SMTP id 71dfb90a1353d-5f1bfbc3d33mr1364317e0c.21.1797531649060;
        Thu, 17 Dec 2026 10:20:49 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm2878295e0c.0.2026.12.17.10.20.48
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:48 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 10/10] doc/test-functional: List the new functional test cases
Date: Thu, 17 Dec 2026 13:20:33 -0500
Message-ID: <20261217182033.965384-11-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182033.965384-1-luiz.dentz@gmail.com>
References: <20261217182033.965384-1-luiz.dentz@gmail.com>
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

Index the new unicast, broadcast, AVRCP and discovery cases.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/test-functional.rst | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/test-functional.rst b/doc/test-functional.rst
index 5405cc7e72f4..6000b4ede57a 100644
--- a/doc/test-functional.rst
+++ b/doc/test-functional.rst
@@ -600,6 +600,7 @@ Test                                         Description
 ============================================ =====================================================================
 test_a2dp_transport_created                  A2DP stream configured over BR/EDR creates a transport on both hosts
 test_a2dp_transport_acquire                  The A2DP transport can be acquired by the source
+test_a2dp_avrcp_play_pause                   AVRCP during SBC streaming
 test_a2dp_disconnect_during_setconf          Disconnecting while SetConfiguration is pending, accepted or rejected
 test_a2dp_reconnect_pending_disconnect       Reconnecting while the peer has not processed the disconnection
 test_a2dp_open_collision                     Both sides send AVDTP_OPEN for the same stream
@@ -651,6 +652,7 @@ Test                                         Description
 ============================================ =====================================================================
 test_bap_unicast_transport_created           Unicast stream configured after pairing creates the transports
 test_bap_unicast_transport_acquire           The unicast transports can be acquired
+test_bap_unicast_ac4                         Stereo LC3 on a single CIS
 test_bap_unicast_transport_resume            Unicast transports released and acquired again
 test_bap_unicast_reconfigure_metadata        Unicast streams reconfigured with new metadata
 test_bap_unicast_discover                    Acceptor discovered and its audio services resolved
@@ -671,6 +673,9 @@ test_bap_broadcast_transport_acquire         The broadcast transports can be acq
 test_bap_broadcast_ac13_transport_acquire    Single sink syncing to both BIS of an AC 13 broadcast
 test_bap_broadcast_restart                   Sink synchronizing again after the source restarts
 test_bap_broadcast_restart_two_sinks         Two sinks of the same BIS synchronizing again after the source restarts
+test_bap_broadcast_two_headbands             Two dual-BIS sinks
+test_bap_broadcast_headband_earbuds          Headband and earbud pair
+test_bap_broadcast_two_earbud_pairs          Two earbud pairs sharing a BIG
 test_bap_broadcast_earbuds_transport_created Two earbuds synchronize to one broadcast
 test_bap_broadcast_earbuds_transport_acquire The broadcast transports of two earbuds can be acquired
 test_bass_past_transport_acquire             Broadcast Assistant transfers the broadcast with PAST
@@ -744,6 +749,7 @@ test_gap_adapter_identity                    Controller address, name and alias
 test_gap_adapter_power                       Controller powered off and on
 test_gap_discovery                           BR/EDR discovery of a discoverable host
 test_gap_timed_scan                          Discovery ends on scanner timeout
+test_gap_stop_timed_scan                     Stop discovery before timeout
 test_gap_discoverable_power_cycle            Host not found while powered off, found again once on
 test_gap_pair_remove                         BR/EDR pairing, then removing the device
 test_gap_rfcomm_transfer                     RFCOMM data transfer with rctest
-- 
2.56.1

