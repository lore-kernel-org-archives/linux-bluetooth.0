Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678734;
	b=DEqyoRQRb14znklnpDbVh+1FNbxxnBVzbB1BVq4CM3HEcfmTxN49tPuRzI09HwBC3iIQ
	 XTQfjDh+Slv7f57BeTRiqJlzFvM0xM1dO1CtfbxrU9/nhxfQyYER9T0xJ5y4SA3ofv3n+
	 45i07/DN93EexjhNBQXE5yE/oDRoH13dO7ANr6i/gDYeUUHw3oHMvlywqjjR5hxRS6P3h
	 lsMMe6Y7yMErEwhH75mLNkFePdMeZBLJJVz/OoiIgLOzus5pPg36DXytzceZ7Y4RTkA6b
	 uABWQ7x5iBEysUWAPEOG4P42SRsF1bsn0P13wE6dvzAdEj0HOnlEN8s6pOtag5LKxMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6bWgWBG7J4xiE4WicB0GtM+qa06TLKBKW1LsxlF0v54=;
	b=VfDAMRfC0NlgYYWq1mSdsBvpntLqDdwHc5CgRBsaCYo/TWSVI53QcK/aeFWyHMosHfkG
	 BBivHQCrhLQSnSvaMUZXsZDgRq7gbJX7OI+b1sv7M9JQk/xmmhl0/idGF2UeVxECX9FoS
	 1QSsUTCkk7nD/8vqwQukhcvADr0PZU9ZvJLXEW5teoPwRxURGepDMiGl+opkgezhortJF
	 3YKP7dbLaPas7vucACM/e7PE2k+X4EBNzMUdYxXZ2CwJvziR3hD1bGLgIN2s6ODkCp30y
	 5p4xAmBeQnsmcEJwxkE0ZP58EIf6pZkMJpn/T/AS3DOoDH0v6J8ZEFmgkJxsb/hQDMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8gUBBuP;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C42606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 00:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8gUBBuP
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-926556efd5eso97097156d6.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 16:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678733; x=1799283533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6bWgWBG7J4xiE4WicB0GtM+qa06TLKBKW1LsxlF0v54=;
        b=b8gUBBuPSILpi6YVBQKNsT0dlrfy/DIO6LT/U6GSNrWJLRnSOJEWwELLvqjGwBBhna
         rfHtOHXJL/4s/ihjDTtMra47MTNLdawLq9xsX9CnajKsdHVwbzceVK13BHpZ5/MMWqzd
         Dxg9IbPtmPTb9sck+Qqupo+lKxgrWtqfchd1LeitXxzH7nAbCuLVTol0g+kiReXChU90
         xOzDCZp25aXQIN0HBsKU8tT/CSl5wi2WdIKNB0j5AzHGM7fEi4zActu4azQFeseIX4aW
         dS8O1G+WFyb+bRBfQYIfN+RfYgYJb/b97k30xyGHjliWvRKf1tuCVijjmqfbE/aa+sil
         j8tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678733; x=1799283533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6bWgWBG7J4xiE4WicB0GtM+qa06TLKBKW1LsxlF0v54=;
        b=UzvD+ZfRLmJ8Nl2WDpdsouYRJjaSFYQ7RhewjzlxMu8bBtex14K233w7DccdDUGqRq
         W+kM8GwuPIuoDE2ZiL6gwRHwAtL9KUm2khO6NM7AQKvA9irDzGtNC9CvAoEPDcYb1oe/
         rqyIswvQevBlt3qplG74JaugIe5mM13O63lI0WhwuVr55Q0wcwPU04rL9lhXCUGCwfMl
         NGq4M2DItdubSxL0ZMzHmVt5m+TWPOvP1oW9QdxxJA7+DYLHGRfDK42GBAGqVXIc2PPZ
         pct2WtUiylpQQgBkDt8/ruhQ9tuib3UWEiO7SOeX5ReCXDxaLHHWVR4aKCHg4AprJ4o9
         vLSA==
X-Forwarded-Encrypted: i=1; AL+hErEHOGMvoxkVC5XlXriUNs651ClnC4kh6H0foIxvdD8fPfLZaWvL5OYXY9NlnpArDTo1raxqIGGWqINPKykYSpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdEe1O45KeR+nwcI4l97x8sNXSaFvpYMQWUZu8YlsLfFDthyCB
	Wat+MirXqwGKtBq/OO+04fHfHMfXLUw9o6MuKuDFrPysIAEWpUs3HAI6
X-Gm-Gg: AZFdTZe12qur5UvEghqKkVLvh7VkA/mFeNkIejJ9fs2CXbFYJms80fSkiAZ7J9VVu2G
	P2phOYBZT+ANaV3NXRyiCVKX99RvlLu1iTUN0aHUdyM1kd7U1eFItE/Qfm6N5yQ8m0ep4wOCT/4
	acq8BWG3tSCGoVBcjOStv1MKDbZ98aQbE5pKzcwiMnsbNaBmdWahfNj1LCq/I1hlabB9T8E+TxL
	FH5e27oJoV4RBlFfR0/Ic0+gFKiFVYCSGWBwu7gNSgkzE13Aofy8UzAWauPRw6HqWMitqD2U/bs
	95wZd1reNbuPTw6wa3Wk9po7FeUPW/BxmZjIn3pAdnwGk60yMgR8lN/lwqIOB+OKTAUquUMke3I
	396I/Q2hs1km0XP/zR19Yy/VYB/1MRvs6m0LcHXd/zpDsPdF4giG60k71ka9or7tOfJfgd9HZqJ
	jh/DPQvrawg6So77YePTe14RU5ZqEBlBTORmORDx+RQdBeKCUYpidDmORzlKAZKJTjU43dmP/28
	Ecl9753kB3ttHQhyyhw+M4eQs9gRX+NyCUy16JBUXranbOkzj4v0ueLfD94JDGNhxD3PQn1wFxK
	MVXrvuHq8Ep3Tx7RENSZt+s7+qRHw7fpvDQm5V5hOogOR+NqkURTvkb5KaLCVhrAy7FUSI7QWlQ
	345epGV0MaEvyb5Y+H0Yz7ke+KjaQaBM1C9gHOglAMGIUxuo=
X-Received: by 2002:a05:6214:4a88:b0:926:56de:3f5f with SMTP id 6a1803df08f44-92656de405emr395905116d6.29.1798678732854;
        Wed, 30 Dec 2026 16:58:52 -0800 (PST)
Received: from nagaette.mynetworksettings.com (pool-108-39-211-138.pitbpa.fios.verizon.net. [108.39.211.138])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92479c8e698sm285674606d6.39.2026.12.30.16.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:52 -0800 (PST)
From: Zero_Chaos <sidhayn@gmail.com>
To: enghitalo@gmail.com
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/6] Bluetooth: hci_event: Disconnect links that complete while being aborted
Date: Wed, 30 Dec 2026 19:58:51 -0500
Message-ID: <20261231005851.3571737-1-sidhayn@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261008222616.2780570-4-enghitalo@gmail.com>
References: <20261008222616.2780570-1-enghitalo@gmail.com> <20261008222616.2780570-4-enghitalo@gmail.com>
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

Hi,

I hit this bug with LE on real hardware, reproduced it in a VM with an
emulated controller, and tested this patch there. It fixes the cases I saw
on the hardware. One similar case is left, an LE connect that runs into
conn_timeout; a change for it is below.

On real hardware: I found the bug in btmon captures of a scanner that makes
many short LE connections, on an unpatched 7.3.10 with several USB
adapters. LE Create Connection Cancel was answered with Command Disallowed
16 times, always just after a successful LE Connection Complete. The kernel
never reported or disconnected any of those 16 links. 12 were still up at
the next HCI Reset, up to 11 s later; the controller reported the end of
the other 4.

In the VM: I reproduced it with hci_vhci and btvirt, and a proxy that holds
LE Enhanced Connection Complete back until the cancel arrives. The kernels
are bluetooth-next at 0c7c851510a2, without and with your patch 3 (alone,
not the rest of the series):

                               without     patch 3      patch 3 and
                                                        change below
  L2CAP socket closed
  while connecting             left up     disconnected  disconnected
  Remove Device while
  auto-connecting              left up     disconnected  disconnected
  conn_timeout (20 s)          left up     left up       disconnected
  cancelled in time            ok          ok            ok

Each was run at least twice, always with the same result.

The timeout case: when hci_le_create_conn_sync() gets -ETIMEDOUT it calls
hci_le_connect_cancel_sync(), which sets HCI_CONN_CANCEL but no
abort_reason. So the connection takes the handle, and
create_le_conn_complete() deletes it without a disconnect.

The change below, on top of patch 3, disconnects the link in that case too.
It also removes the hci_conn_drop() for HCI_CONN_CANCEL.
create_le_conn_complete() drops the same reference, and with an earlier
version that kept the call I once got the WARN_ON(refcnt < 0) in
hci_conn_timeout().

With both changes, KASAN, lockdep and kmemleak report nothing in 12 runs
of the three cases. l2cap-tester, smp-tester, sco-tester, iso-tester and
mgmt-tester (BlueZ 5.88) give the same results as without them; "L2CAP
BR/EDR Client SSP - Success 2" and "ISO Connect - Reject" fail either way.

So the bug is confirmed on real hardware, and the fixes in the VM only: I
have not yet run a patched kernel with the real adapters. I have not tested
the rest of the series either.

Would you like to add this to a v4? I can also send it as a separate patch,
or send the reproducer.

An AI assistant assisted me with the analysis, the change, the tests and
this mail. I have read and reviewed all of it.

Thanks,
Zero_Chaos

--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6583,15 +6583,20 @@
 	 * hci_conn_failed function which is triggered by the HCI
 	 * request completion callbacks used for connecting.
 	 */
-	if (status || hci_conn_complete_set_handle(conn, handle))
+	if (status)
 		goto unlock;
 
-	/* Drop the connection if it has been aborted */
-	if (test_bit(HCI_CONN_CANCEL, conn->flags)) {
-		hci_conn_drop(conn);
+	/* A connect attempt that timed out is cancelled without an abort
+	 * reason, and create_le_conn_complete() then deletes the connection.
+	 */
+	if (test_bit(HCI_CONN_CANCEL, conn->flags) && !conn->abort_reason) {
+		hci_disconnect_unused(hdev, handle, HCI_ERROR_REMOTE_USER_TERM);
 		goto unlock;
 	}
 
+	if (hci_conn_complete_set_handle(conn, handle))
+		goto unlock;
+
 	if (conn->dst_type == ADDR_LE_DEV_PUBLIC)
 		addr_type = BDADDR_LE_PUBLIC;
 	else
