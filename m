Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798641961;
	b=zljId4lpuMiOEQeS7VUI7iq+356NKah23I1i30PID5F77sDNr2vuY0wxLchY8EH/Jxeu
	 C5QAlzknYYmIC+JtcCheGlMmyNlPSL5Aj3wb8vetshbQh9PFJbMBsv0Ft94gqtNxlC/Ri
	 JTW9/9GL6tQA0g62bY+ggW90xfXxy2EJ5WEcUs1WGJdl9iyumop08Ay7/jN2L04i5UAjB
	 94wcQZadEydHm5f0bf0JovFdNYZvjQTNaWE/oGYxeNI0+NSISWYKu+JKv69MLg7RcDAct
	 te23lw8fIseV2rqt8gGCtCETV4s3bxQTc4WPkDG3oRTk7x/mF3YGqd+cXK0rGdHkOsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641961;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jHK2ZFCwnBDGR/64mg3RLc/NdcOyooeGAHIiuW8tkGU=;
	b=bB6PHQVt1UaSy2PPMLoWiIw3GSaevlterjtvFMM5dq/J0nOEFGkYGhOdcd4jywL2WfxE
	 M0tHzVuvCGizZeOvwF9WQX2pZC6+AaBz/J19T5r6157wD/dCB1nIcvQU5wXLImSHjPR+W
	 hGaP/fKnln4MsV7o2DA8MFI+XUOMebrrlWqmzKGJPkSEatrKbdaBIK5+2bVRCNVFOtara
	 u6+Y1cnG3EdBPHnsiWbCxFa93zuRAtcTiNzt57KlSKNaMZ6NsVWoKum0EjVsxO9dVOhIV
	 CaOmBbJ35AUB/27WdQ7yU1/UtyJQuUBvPeBrKmVwp/E2eND4PiQ2gm6+TUYQiR6jFhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MC5GYplK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D285606A690;
	Wed, 30 Dec 2026 14:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MC5GYplK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798641961;
	b=YatflU0So45qkGalfiJUcjMIlhJ3xGNa5tP0v12dUUkxuu4hCalQClrYeLUV6AmbcTK7
	 fmvDsfOt2SxqyQoDvZGRRVQP4nKjAiadcyefDFZI9BBBskOxHK549rCdUuBqpmrQfe0gv
	 6o9kFMlvPa1Sj93UZBz+pk9kbizWYfy2Gk30IALoHZrI9pfIramq5J/bdqqvPMtI9hQl4
	 tYQRND/lQUOqY0jeDAXfN+yy3IiqvxAjYImZ1FoiIwV236B4IX0GiQ7jTD7NjDFZjyf4u
	 V4bmJSqGyr1TNUw93Fkpoc80DoUGs2VmOsPAxqz2I8oF1uUiYxiJfll4uva6+LVuiEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798641961;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jHK2ZFCwnBDGR/64mg3RLc/NdcOyooeGAHIiuW8tkGU=;
	b=0x4wi700fs9uq/fg+r5QWbbWScfDGtEL6+cahDL3z7WP25cu81KER+Qqlie3rIPZFwvE
	 3fmVBXhdTBakcNGBmHnKcRpEsTdzUhftH7eLkAVHTfNS0iz2LyoZ4/dl103slTV+j7gO/
	 y6WJIqY6/8rtN331a1DtjMheaqNSGxSauEpU9OGGWmeFOWJGP+1fI4EackX7MdrclFufn
	 pxTxv/+CVrnkju76kjfYa+gJBJY2Lx5flqftHcKdBj4v0eTYNQHmCqhI8lilTgjgoOf5t
	 lL0mLFW4+tPt7MkWZ4wfiPEXhfccirzRImAo3ZgvTj7q2iHY8qiHw9625+6Jetvcp+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 711BA1F000DA;
	Wed, 30 Dec 2026 14:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641961;
	bh=jHK2ZFCwnBDGR/64mg3RLc/NdcOyooeGAHIiuW8tkGU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MC5GYplK/HhpweKDPODuCnZGBIG79uh0ipqqYRZcAe0Sm0tXHbU+HqsrTeprwFg+m
	 jo6+uL8Ue2nzHkA21yHF/a/2aqvjnFAzDe+Mz+wdoFiAyKHNXLIul3Wc1LJSGNGgRD
	 ZaWl5hPjiyEU8R0YUcTvfDxgnQ2O5z3ISmKyh8D9zGcH/joynU6PuMSKU8Qo1wWJJU
	 pO3CVtcAoUlVYj716LNeOZfq3cmtronaObN0UuLeV3XBnAWVmaxwI2BToCsxALOmFh
	 WiT9IDM4ZDPVXM3hGBofnbVmgysVfXEbvkLH0WGyDWMILY+kef13RyBcxKm7DD4bSd
	 nC+2I4r3XYOqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1DA958B64;
	Wed, 30 Dec 2026 14:45:59 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Wed, 30 Dec 2026 16:45:59 +0200
Subject: [PATCH v2] Bluetooth: ISO: drain the accept queue of a socket in
 every state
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
Message-Id: <20261230-p-24-v2-1-1878fd1112e8@akamai.com>
X-B4-Tracking: v=1; b=H4sIACYZNWsC/zWNywrCMBBFf6XM2khmKLW68j+ki2mc2FH6IKlFK
 fl3+8DlgXPPnSFKUIlwyWYIMmnUvluADhm4hruHGL0vDGSpQKLSDIZyQ2xPWKDNmR0s6hDE62f
 L3Kqd47t+ihvX7Wo0Gsc+fLefCVfvnzzvyQkNGo9ifV56YV9f+cUt69H1LVQppR8xmjM/qwAAA
 A==
X-Change-ID: 20261228-p-24-2a0716104aac
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Iulia Tanasescu <iulia.tanasescu@nxp.com>
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
 linux-bluetooth@vger.kernel.org, Arad Cohen <arcohen@akamai.com>, 
 Pauli Virtanen <pav@iki.fi>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798641959; l=4007;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=ETmPURIAzWGGFCcCdY4mwjdapoSz9JaJb20Lwdh8G14=;
 b=w8FKhOLnwzeVjNLZbBBVx9Iss0AtscBVIhCUpS17xsJg4CN5mO/G9OE1+mkFlAnXIKcbZayWp
 akI+RGEzJS0ATDuRY2oxSRqY9g6PMeiMf63CsrXJNmeFosZUsCOwYzX
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

A PA sync socket is moved to BT_LISTEN before the BIG sync is requested,
and BIS children are queued on it with only a raw parent pointer. The
socket can leave BT_LISTEN while children are still queued:

- If the PA sync is lost, iso_chan_del() moves it to BT_CLOSED.

- iso_sock_accept() moves it to BT_CONNECTED when bc_num_bis reaches 0.
  If a BIGInfo report with fewer BIS arrives after the BIG sync was
  requested, bc_num_bis is lowered, and this happens before all children
  are accepted.

__iso_sock_close() drains the accept queue only in BT_LISTEN. In the
other states the socket is freed while the children still point at it.
When the BIG is lost later, iso_chan_del() on a child uses the freed
parent:

  BUG: KASAN: slab-use-after-free in iso_chan_del+0x135/0x290

Drain the accept queue at the start of __iso_sock_close(), in every
state. For a socket without children this does nothing. The calls in
iso_sock_recvmsg() stay, because a child can not be accepted once the
socket has left BT_LISTEN. Correct the comment there.

Older stable trees need commit 296e7f3c5071 ("Bluetooth: ISO: set
BT_LISTEN before requesting a BIG sync") first. It adds
iso_sock_flush_accept_q().

Found with an AI-assisted code review. The fix and this message were
written with AI assistance. Both cases were reproduced with an emulated
controller on /dev/vhci, without changes to the kernel.

Fixes: fbdc4bc47268 ("Bluetooth: ISO: Use defer setup to separate PA sync and BIG sync")
Fixes: 0e6dfac5f2c4 ("Bluetooth: iso: Allow BIG re-sync")
Fixes: ce57442a3792 ("Bluetooth: ISO: fix leaking sk after socket release")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Tested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM) with an emulated
controller. v1 fixes only the first case: with the second one KASAN
still reports the use-after-free. With v2 both are clean.
A reproducer is available to the maintainers on request.

Changes in v2:
- drain in every state, not only in the default branch
- describe the second case
- correct the comment in iso_sock_recvmsg()
- Link to v1: https://patch.msgid.link/20261229-p-24-v1-1-f1e0f48feafb@akamai.com
---
 net/bluetooth/iso.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index b77f62c395e9..d1578cd8908e 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -1018,8 +1018,6 @@ static void iso_sock_cleanup_listen(struct sock *parent)
 {
 	BT_DBG("parent %p", parent);
 
-	iso_sock_flush_accept_q(parent);
-
 	/* If listening socket has a hcon, properly disconnect it */
 	if (iso_pi(parent)->conn && iso_pi(parent)->conn->hcon) {
 		iso_sock_disconn(parent);
@@ -1097,6 +1095,12 @@ static void __iso_sock_close(struct sock *sk)
 {
 	BT_DBG("sk %p state %d socket %p", sk, sk->sk_state, sk->sk_socket);
 
+	/* Children that were not accepted yet only have a raw pointer to this
+	 * socket, so drain them in every state: a PA sync socket can leave
+	 * BT_LISTEN while BIS children are still queued on it.
+	 */
+	iso_sock_flush_accept_q(sk);
+
 	switch (sk->sk_state) {
 	case BT_LISTEN:
 		iso_sock_cleanup_listen(sk);
@@ -1986,9 +1990,8 @@ static int iso_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 				if (err && sk->sk_state == BT_LISTEN) {
 					/* Discard any child socket that may
 					 * have been queued while the socket
-					 * was in BT_LISTEN, as the cleanup of
-					 * BT_CONNECT2 doesn't drain the
-					 * accept queue.
+					 * was in BT_LISTEN, as it can't be
+					 * accepted in BT_CONNECT2.
 					 */
 					iso_sock_flush_accept_q(sk);
 					sk->sk_state = BT_CONNECT2;

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-24-2a0716104aac

Best regards,
--  
Shahak Morag <smorag@akamai.com>


