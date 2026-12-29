Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548532;
	b=gMWAwRsbaXptfT+DYuntqsWV+xHNk7R0Jyv9DMDfHZdaxLo4axQTWEJabIyQsZzu+Emt
	 DWZN3sjTIbRNS032+E2OdRG6neC9Zc/r4/UMUxAW7WkPVCCEVDzdh7GezA4IHIYLuHL1n
	 2bVXIf7agTNEUiT09NbljblH2tXN+6zwEbK0Px+qmhOlv/In8AkrPV0tlIZsFaJ3xxJ49
	 hnxOXeddq4anf8vNDy8dDRBhgWrSpq2yYBr2qiWT+yN0NzrkMWaw46fzTmFxiHo+EydWk
	 IB39LPUzfgA5KBtg6+QejkWp9q/atOg0P1kLpenH+arEDQrIUoqPbDtfvtYGGVLW7jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548532;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FANZGN5LQNamjilQAjRg2bamtOh4pxnk//YuLG2IPA4=;
	b=yfoGlzPbbH9IYNZNIEXGBsC6EkPTEU/3hjfQj8v6ecwv49QHnbBzKgdsRKq7hh+hY4bn
	 tBePDFTzbdXOe6miXq2p67x/EOruCrHn17AC/fL0mq++pwoUyXbFPWvQHS2lXh53khKpZ
	 k93BZTImLSQJ6x/4zHDpud1pwXACsCuYKbroywLByM0VOCUwgFiqmdRkfADx7NE2W7SOm
	 5hbUA6LinJkZ/FcDqz55KFbdmU5BURwI/SjUWsyq/mxEnpSHzYZjZ94AHCKWuCmgL6zjn
	 GjYMkGB2j9srQwVvwum8SbVUk6yTTw+8SmyOPSF0rD2V2vJr/EVhemUNtQU7OtZHBDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfcZ+JsJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286A7606A68C;
	Tue, 29 Dec 2026 12:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfcZ+JsJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548532;
	b=jSR5dLRgYpC6NON+YtVzyrdsG9v+rHAny9e/KMlBLr658KmURMKKRfIIoghBnbkkiXSH
	 XGZOYL1m9Y66PKSE9bv5U4jebdgOZ/XvoWF+V5n2RMvXjInT2TF67wnqqPXSFyjQlHN3w
	 5Wx56ZN850k/5++DB3YS+6OB+Gz/cE+3uAkFfoktviMHnXau0zr6wYz6K5H25uYSCEnFi
	 afNTG44bFEdop49RpfS0eik0X3ekCG3dq38HWLeGydn8EF0dXYAkSJq9rFNBtKszz+vV1
	 K3H29zbcll5GmvvZbUBPElCWbaLsW+ULqBalf7pBny7zcBUs8eYv9DODHFAKFe7UBeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FANZGN5LQNamjilQAjRg2bamtOh4pxnk//YuLG2IPA4=;
	b=beqFigI+VME3KJF9MY6rwtCwd/m+KbHr/S1Xy/oOnqU4HGzE7h6Appg+CZl0ymz44DdJ
	 J7r7rLUo/O52lyQiMHVGTDsgoYhVA1VeXWFinR147/R+Om+pEGmFyuu+MDi/OMxsCIqfb
	 qFj5FibEO8hCcqF+uDYnUeVbmY1IN0Y9ARSx6BPm35ozC4qvbjqbj6SZryr1Ba73spG2Y
	 R7Ty9QS5ROHEoW+pLs2wSBAS7Z6MJ7smxO6F/rb8xB+XE/wRxdCI0psYVdpTHnKj1BVHm
	 KYwaYeldLyJ6h1p9TVLcDbJ1LpbVI9Pne2jIt+yh11fdrwvtASAdWIcaa5ONzwJKXqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 186BE1F000DA;
	Tue, 29 Dec 2026 12:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548532;
	bh=FANZGN5LQNamjilQAjRg2bamtOh4pxnk//YuLG2IPA4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jfcZ+JsJBHZMQApzaqPdefWmI0j/9mWGTqeUojkrEghXWJxR7NHLzHu2DzgD50q9l
	 rXXSrvjtBmVj/FHUJKqZ3VueqAxFRCkgLIuyJa3H3LawS+g1iDeqQJcUc/N1tGdCd/
	 CGgmFh3uKpGI8npkB8gETLgIt3yERfq6/epbmn5K0r6efpppwQlW6JcZ58eemvcWgN
	 uUS+Ir1h3oeBJZg8X8Dpzak0CHfJlrycJb5y/GPSnGZ5OPCSYfAEnatY5y8grFx3Ml
	 vsqwTiJ/MepOMiicpFZAuWjY43o1D4N6rjw9DNKLvAWOgH+ww4QlzEVfXB4FybnHi6
	 scC3YfpyNpUPg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 986F25863F;
	Tue, 29 Dec 2026 12:48:50 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:48:46 +0200
Subject: [PATCH] Bluetooth: ISO: drain the accept queue of a closed PA sync
 socket
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-p-24-v1-1-f1e0f48feafb@akamai.com>
X-B4-Tracking: v=1; b=H4sIAC2sM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdIxNdo0QDc0MzQwOTxMRkJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAPufzzxoAAAA
X-Change-ID: 20261228-p-24-2a0716104aac
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Iulia Tanasescu <iulia.tanasescu@nxp.com>
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
 linux-bluetooth@vger.kernel.org, Arad Cohen <arcohen@akamai.com>, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548525; l=1955;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=dnBWP6xCafdMP7MHcy7xWpzCdtHyjCxor5UExp6aCGY=;
 b=M6QX+bayCkZXMD8gmRDfhr7Br4VHYEabz6uHNfvQ8DwTfeFY6LAj2lFejW6XTufH1/yaJSwrR
 Cqth0ClBkY8AKgAQCQ2NX/iOYiViUdwd753aMoWsLrPOxyydCxkjlfT
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

A PA sync socket is moved to BT_LISTEN before the BIG sync is
requested, and BIS children are queued on it with only a raw parent
pointer. If the PA sync is lost, iso_chan_del() sets the socket to
BT_CLOSED but leaves the accept queue alone. Closing it then takes the
default branch of __iso_sock_close(), which does not drain the queue,
so the socket is freed while the children still point at it. When the
BIG is lost later, iso_chan_del() on a child uses the freed parent.

Drain the accept queue in the default branch of __iso_sock_close()
too, as is already done for BT_LISTEN.

Found with an AI-assisted code review.

Fixes: fbdc4bc47268 ("Bluetooth: ISO: Use defer setup to separate PA sync and BIG sync")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
Tested on a KASAN kernel in QEMU with an emulated LE controller on
/dev/vhci; not tested on real hardware.
---
 net/bluetooth/iso.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index b77f62c395e9..6b2a7a52596a 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -1124,6 +1124,12 @@ static void __iso_sock_close(struct sock *sk)
 		break;
 
 	default:
+		/* A PA sync socket in BT_LISTEN may have been moved to
+		 * BT_CLOSED by iso_chan_del() while BIS children were still
+		 * queued on it. Those children only keep a raw parent
+		 * pointer, so drain them before the socket can be freed.
+		 */
+		iso_sock_flush_accept_q(sk);
 		sock_set_flag(sk, SOCK_ZAPPED);
 		break;
 	}

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-24-2a0716104aac

Best regards,
--  
Shahak Morag <smorag@akamai.com>


