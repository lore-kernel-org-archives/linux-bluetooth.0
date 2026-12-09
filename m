Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818357;
	b=SXBMQLuNhB59D1DKHLuUEAbSHS2ysKJE9QCZTydc+mNUh+ceN/kZVRV+9k3Ajwb9j1Zm
	 Peht/yRd8nBSc4dj1lAlmEd59Nv1C8xBrFX+NCnflBdkUIbktf7kQAM8KzqUGoLQZvv5A
	 t/+5bsoB7Aj5+NmQR7bh122OukN+0gsC4yAQBHuOc9YXC85jJQEnl78hx6axaot/wgpFF
	 KW2pOvj/lTgEdp/RXIvvhYm0mYt1XxWyPcycFZwUeteidn7ttM3cTVXfRuxXHaYz11Xxq
	 10l0bKaOiywrOw+nD2HsRZwtDXY/9OHNyib9fH+5QRlcGpMcv6Lr6o6CIFzAF2pYHcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818357;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rWttKpUb8BpNlefZC2L4cWhKdYCY4ynNg92HdZeHa4I=;
	b=ahkcSTk26YirgGIy/NiUla2P+uixi5YJk7cJqcc5XsFCKGgKquh4cbk+2VzP/rlIjelq
	 56XJkRXBvuKZJWXGq3k4PiV+8ubUDnJNeiyK3trJeaTHQZMN0RHp42hQ2LXa85yidJEn3
	 uZaUFKVEDz+TO4ydFtj1IynpGf9EkXo+5JBlKO1gcEqdJC//9dKJeTKcRBcoe8R/ByPS+
	 MpgKZtFbo1NSeQHJq0mQ6YBcM17XgpW9pmq4eVL4Kuh2J+YvUBvntfavoxaOcOsP/9H+V
	 dB1tMdAWEYUpyUVzR/Fv5xMZ63WbJXkBsig+k1wu5PQ1WGa9rREjN6Rc6XRO3Qm29MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7NVRy4W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1580606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7NVRy4W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796818357;
	b=DtAFuzqh6y8la8cWkG4RopdFWsEsOuS9cklmMvgX43kPvWnSleZAePQfrtW8r1l9bv8d
	 SOj8lXllxMqw0MNTXpxNYt6JSa6QuqhX8X/DSg5NUXdYykKp2DPcRg3MvZjmXB8ylUpUT
	 jvDvnsquzprb3OMHpfU38FmiO5E9FX/okcNw3+XEYbPiikzjGZXMnnsoe8MySl5pXocmM
	 JGGBvZIMAOxydGmAlSa10R1YHDfMZXM8BYhBxsHubpJM8untcscTFl3I8CGlhw9sl4yXT
	 Z3MD0qipD9jtvCheSLQq4DdOp9tEjDlKyULrq3H62yKXHv7HICxHnV6k1mJS7NZyo4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796818357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=rWttKpUb8BpNlefZC2L4cWhKdYCY4ynNg92HdZeHa4I=;
	b=3dQE+xFh8QxidsRw6MErUYd8wjLTL/Ml63DQ5Bokp7aFRd8a+OEV1EJyun1OnxcSkDfS
	 isBUVwz9HsRdLtclotRkegY5RKYSkEufyULn64Qb51w7qm5EKXs6sra5urlfJbTK5XL9r
	 Ag986sDnteOx+lRbQLXAVM9e5M9y4VtvatFM9klKro8YlCjzsgathR3BL4qh1LLuyYAxo
	 C/MC2AG5s5ILp6nYAtd2l0PY0DlwX86wqnbDc7J6qMLjsH9SV98DXQyuxHfAU2UjfHeNd
	 GUQFm9UQLTKdBpPI3I2D+jh2A64YW3Ymt/rDIY04y+JUFWICgTFSbW0bX7w8UiQiLiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD2C11F00A04
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818357;
	bh=rWttKpUb8BpNlefZC2L4cWhKdYCY4ynNg92HdZeHa4I=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=I7NVRy4W2IetEHqqL93cKATksHdkOuIuP8ULvpJXtUZ53Aw/i82GwFb/gA9rloCE1
	 8CONiF++XtdTjlBOqt+mSjDzc7evNB6EYkpQRzjJf1JaUX1bxMCRSkvfW3xVB0ijnR
	 +DSbjYX4nGXZl4mScG1vcQ111tTj8PRTCImTxw0iOYUganCsBYArfStYk34ufPfNjv
	 3i/y/IF6VkiFZ86BKP4lSCpG3VAEhAm+7GiQK6PoLjIbqR/rCqsNdzFoS1SQPfkrPV
	 kp7DfTH3s7Bar0K8I1FByJjmtuozbyhbtBzME3OC4xoHgSYGi97zMtx6FWvehy93rQ
	 CQrjw2KN12TiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D05F518E3
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:12:36 +0000 (UTC)
From: =?utf-8?q?Beno=C3=AEt_Perrin_via_B4_Relay?= <devnull+benoit.perrin.m4x.org@kernel.org>
Date: Wed, 09 Dec 2026 13:09:24 +0100
Subject: [PATCH BlueZ 1/2] audio: Fix service stuck connecting when stream
 is released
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
Message-Id: <20261209-a2dp-open-collision-v1-1-20d53f68519e@m4x.org>
References: <20261209-a2dp-open-collision-v1-0-20d53f68519e@m4x.org>
In-Reply-To: <20261209-a2dp-open-collision-v1-0-20d53f68519e@m4x.org>
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796818355; l=2217;
 i=benoit.perrin@m4x.org; s=20261209; h=from:subject:message-id;
 bh=hWSl3FeUeEPTBCs6CnYuaGyKiJAca9nzOX55K4+QiGk=;
 b=HgoCgYNgp0hzeXqCukD5aAdSiZq4hyfwQde2JoNxIeclkATe10OF2Pk84QL8NIf6sTFxFoaDy
 dNE6H84CiV+DCxFB08gQsLy1RmGONRsgiAaK2Ny59SbwjvwL2GIog/x
X-Developer-Key: i=benoit.perrin@m4x.org; a=ed25519;
 pk=HULaTzCz1QTCbYwWJQ2w9pdGDSb2y5p16zHkLPREngU=
X-Endpoint-Received: by B4 Relay for benoit.perrin@m4x.org/20261209 with
 auth_id=1811
X-Original-From: =?utf-8?q?Beno=C3=AEt_Perrin?= <benoit.perrin@m4x.org>
Reply-To: benoit.perrin@m4x.org
Content-Transfer-Encoding: 8bit

From: Benoît Perrin <benoit.perrin@m4x.org>

If the stream of a connecting service goes back to idle after its
setup callback has been called with it, e.g. when the remote Open
collides with ours and the transport channel is then never connected,
nothing completes the service: Device1.Connect() gets no reply until
the link is lost, and then fails with br-connection-busy until
Device1.Disconnect() is called.

Complete the service with -EAGAIN when the stream goes idle, which
only has effect while it is still connecting, so the policy plugin
can retry the connection.

Link: https://github.com/bluez/bluez/issues/2989
Fixes: 745a7e2b0cf9 ("audio/sink: Fix not notifying service about connection state")
Fixes: 5e8b5ce9fcca ("audio/source: Fix not notifying service about connection state")
Assisted-by: Claude:claude-fable-5-2
---
 profiles/audio/sink.c   | 7 +++++++
 profiles/audio/source.c | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/profiles/audio/sink.c b/profiles/audio/sink.c
index 3363f421f..95c710552 100644
--- a/profiles/audio/sink.c
+++ b/profiles/audio/sink.c
@@ -152,6 +152,13 @@ static void stream_state_changed(struct avdtp_stream *stream,
 		}
 		sink->stream = NULL;
 		sink->cb_id = 0;
+
+		/*
+		 * The stream may be released before reaching OPEN, e.g.
+		 * if its transport channel is never connected, in which
+		 * case nothing else completes the connection.
+		 */
+		btd_service_connecting_complete(sink->service, -EAGAIN);
 		break;
 	case AVDTP_STATE_OPEN:
 		btd_service_connecting_complete(sink->service, 0);
diff --git a/profiles/audio/source.c b/profiles/audio/source.c
index 54f9c4a4e..10c16920e 100644
--- a/profiles/audio/source.c
+++ b/profiles/audio/source.c
@@ -149,6 +149,13 @@ static void stream_state_changed(struct avdtp_stream *stream,
 		}
 		source->stream = NULL;
 		source->cb_id = 0;
+
+		/*
+		 * The stream may be released before reaching OPEN, e.g.
+		 * if its transport channel is never connected, in which
+		 * case nothing else completes the connection.
+		 */
+		btd_service_connecting_complete(source->service, -EAGAIN);
 		break;
 	case AVDTP_STATE_OPEN:
 		btd_service_connecting_complete(source->service, 0);

-- 
2.53.0


